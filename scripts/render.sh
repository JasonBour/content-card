#!/usr/bin/env bash
# 渲染卡片 HTML → PNG
# 用法: render.sh <input.html> <output.png> [width] [height] [query]
# 示例:
#   render.sh card.html card.png                 # 单张步骤卡
#   render.sh card.html cover.png 810 1180 "card=0"   # 系列卡封面
#   render.sh card.html p1.png 810 1180 "card=1"      # 系列卡第 1 页
set -euo pipefail

IN="$1"; OUT="$2"; W="${3:-810}"; H="${4:-1180}"; Q="${5:-}"

CHROME_CANDIDATES=(
  "/c/Program Files/Google/Chrome/Application/chrome.exe"
  "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe"
  "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
  "/c/Program Files/Microsoft/Edge/Application/msedge.exe"
)
BIN=""
for c in "${CHROME_CANDIDATES[@]}"; do
  [ -f "$c" ] && BIN="$c" && break
done
[ -z "$BIN" ] && { echo "ERROR: 未找到 Chrome/Edge，请把浏览器路径加入 CHROME_CANDIDATES" >&2; exit 1; }

# 转成 Windows 绝对路径并拼 file:// URL
WIN_IN=$(cygpath -w "$IN" 2>/dev/null || echo "$IN")
URL="file:///${WIN_IN//\\//}"
[ -n "$Q" ] && URL="${URL}?${Q}"

WIN_OUT=$(cygpath -w "$OUT" 2>/dev/null || echo "$OUT")

"$BIN" --headless --disable-gpu --hide-scrollbars \
  --screenshot="$WIN_OUT" --window-size=${W},${H} "$URL" 2>/dev/null

echo "OK: $OUT"
