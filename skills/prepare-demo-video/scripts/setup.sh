#!/usr/bin/env bash
# One-time machine setup for prepare-demo-video. Safe to re-run; it only installs what is missing.
set -euo pipefail
C="$HOME/.cache/prepare-demo-video"; mkdir -p "$C/kokoro" "$C/node"
need() { command -v "$1" >/dev/null 2>&1; }
if [[ "$(uname)" == "Darwin" ]]; then
  need brew || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
  for p in ffmpeg node espeak-ng python@3.12; do brew list "$p" >/dev/null 2>&1 || brew install "$p"; done
else
  need ffmpeg && need node && need espeak-ng || { echo "Install ffmpeg, node 20+, espeak-ng, python3-venv with your package manager"; exit 1; }
fi
PY=$(command -v python3.12 || command -v python3)
[[ -x "$C/venv/bin/python" ]] || "$PY" -m venv "$C/venv"
"$C/venv/bin/pip" -q install --upgrade pip
"$C/venv/bin/pip" -q install "kokoro-onnx==0.6.1" soundfile
base=https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0
for f in kokoro-v1.0.onnx voices-v1.0.bin; do
  if [[ ! -s "$C/kokoro/$f" ]]; then
    # reuse a HyperFrames download if present, else fetch (~330 MB total)
    hf="$HOME/.cache/hyperframes/tts/$([[ $f == *.onnx ]] && echo models || echo voices)/$f"
    if [[ -s "$hf" ]]; then cp "$hf" "$C/kokoro/$f"; else curl -fL --progress-bar -o "$C/kokoro/$f" "$base/$f"; fi
  fi
done
[[ -d "$C/node/node_modules/puppeteer-core" ]] || (cd "$C/node" && npm init -y >/dev/null && npm i -s puppeteer-core@23.11.1)
npx --yes hyperframes@0.8.163 doctor || true
echo "OK: voice, capture and render tools ready in $C"
