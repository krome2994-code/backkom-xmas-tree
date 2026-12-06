#!/bin/bash
# macOS 双击运行：自动起本地服务并打开浏览器
cd "$(dirname "$0")" || exit 1
PORT=8000
( sleep 1; open "http://localhost:$PORT/index.html" ) &
python3 -m http.server "$PORT"
