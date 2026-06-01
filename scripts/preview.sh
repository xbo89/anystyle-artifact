#!/usr/bin/env bash
# Start a static file server in the current directory and open the latest demo in the browser.
#
# Usage:
#   scripts/preview.sh           # serves the current directory on :5173
#   PORT=8080 scripts/preview.sh # custom port

set -euo pipefail

PORT="${PORT:-5173}"

# Find newest artifact in demo/, if it exists
LATEST=""
if [[ -d "${PWD}/demo" ]]; then
  LATEST=$(ls -1t "${PWD}/demo" 2>/dev/null | head -n 1 || true)
fi

URL="http://localhost:${PORT}/"
if [[ -n "$LATEST" && -f "${PWD}/demo/${LATEST}/index.html" ]]; then
  URL="http://localhost:${PORT}/demo/${LATEST}/"
fi

echo "Serving $(pwd) on $URL"
echo "Stop with Ctrl-C."

# Open browser in background; ignore failures (e.g. headless)
(sleep 1 && (open "$URL" 2>/dev/null || xdg-open "$URL" 2>/dev/null || true)) &

exec python3 -m http.server "$PORT"
