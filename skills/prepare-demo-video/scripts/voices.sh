#!/usr/bin/env bash
# Render one line in several Kokoro voices so the user can pick a speaker by ear.
# Usage: voices.sh "<line>" <out_dir> [pronounce.json]   -> out_dir/voice-<name>.wav
set -euo pipefail
H="$(dirname "$0")"; PY="$HOME/.cache/prepare-demo-video/venv/bin/python"; mkdir -p "$2"
for v in af_heart af_bella af_nicole bf_emma am_michael am_fenrir bm_george; do
  "$PY" -I "$H/tts.py" "$1" "$2/voice-$v.wav" "$v" 1.04 "${3:-}" | tail -1
done
