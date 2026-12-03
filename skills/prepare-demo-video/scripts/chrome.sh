#!/usr/bin/env bash
# Start a separate Chrome the agent can drive (remote debugging on :9333, its own profile).
# The user logs in once in this window (GVM, prod, admin tools); the session persists in the profile.
# Usage: chrome.sh [url]
set -euo pipefail
PROFILE="$HOME/.cache/prepare-demo-video/chrome-profile"; mkdir -p "$PROFILE"
if curl -s http://127.0.0.1:9333/json/version >/dev/null; then echo "Chrome already listening on 9333"; exit 0; fi
BIN="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"; [[ -x "$BIN" ]] || BIN=$(command -v google-chrome || command -v chromium)
nohup "$BIN" --remote-debugging-port=9333 --user-data-dir="$PROFILE" --no-first-run --no-default-browser-check \
  --window-size=1920,1180 "${1:-about:blank}" >/dev/null 2>&1 &
for _ in $(seq 1 30); do curl -s http://127.0.0.1:9333/json/version >/dev/null && { echo "Chrome ready on 9333"; exit 0; }; sleep 0.5; done
echo "Chrome did not start"; exit 1
