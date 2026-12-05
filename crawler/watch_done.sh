#!/bin/bash
# 等待爬取完成，把最终状态写入文件
for i in $(seq 1 240); do
  S=$(curl -s -m 5 "http://localhost:8899/api/status" 2>/dev/null)
  STATE=$(echo "$S" | python -c "import sys,json;print(json.load(sys.stdin).get('state',''))" 2>/dev/null)
  if [ "$STATE" = "done" ] || [ "$STATE" = "error" ] || [ "$STATE" = "idle" ]; then
    echo "$S" > "E:/claw/20260730-15-11-53-783/nuanyang/crawler/final_status.json"
    echo "FINISHED state=$STATE at iteration $i"
    exit 0
  fi
  sleep 10
done
echo "TIMEOUT waiting crawl"
