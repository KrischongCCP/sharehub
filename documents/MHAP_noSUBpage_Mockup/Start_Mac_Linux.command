#!/bin/bash
cd "$(dirname "$0")"
URL="http://localhost:8080/index.html#/en/"
if command -v python3 >/dev/null 2>&1; then
  (sleep 1; (open "$URL" 2>/dev/null || xdg-open "$URL")) &
  python3 -m http.server 8080
else
  open index.html 2>/dev/null || xdg-open index.html
fi
