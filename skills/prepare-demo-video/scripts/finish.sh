#!/usr/bin/env bash
# Build, render and package. Usage: finish.sh <project_dir> <OutName>   (writes to ~/Desktop by default)
#   <OutName>.mp4            1080p30 master (hyperframes "high")
#   <OutName>-share.mp4      <= 29 MB, for chat/email/Slack
#   <OutName>-web.mp4        ~1.2 Mbps faststart copy when the master is > 40 MB: EMBED THIS on Confluence
#                            (bigger files upload but the player shows "Preview unavailable")
#   <OutName>-confluence.mp4 only when the master is > 100 MB: full quality, link it under the player
#   <OutName>-contact.jpg    one frame every 6 s, for a last visual check
set -euo pipefail
P=$(cd "$1" && pwd); N=$2; OUT=${OUT_DIR:-$HOME/Desktop}; H="$(dirname "$0")"
python3 "$H/build.py" "$P"
python3 "$H/mix.py" "$P"
npx --yes hyperframes@0.8.163 lint "$P" | tail -3
npx --yes hyperframes@0.8.163 render "$P" -f 30 -q high -w 3 -o "$OUT/$N.mp4" --quiet
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$OUT/$N.mp4")
SZ=$(stat -f%z "$OUT/$N.mp4" 2>/dev/null || stat -c%s "$OUT/$N.mp4")
if (( SZ <= 29*1024*1024 )); then cp "$OUT/$N.mp4" "$OUT/$N-share.mp4"   # already small enough
else  # share copy: pick a video bitrate that lands ~27 MB
  VB=$(python3 -c "print(max(500, int((27*8*1024)/$DUR - 140)))")
  ffmpeg -loglevel error -y -i "$OUT/$N.mp4" -c:v libx264 -preset slow -b:v ${VB}k -maxrate $((VB*14/10))k -bufsize $((VB*28/10))k \
    -c:a aac -b:a 128k -movflags +faststart "$OUT/$N-share.mp4"
fi
if (( SZ > 40*1024*1024 )); then
  ffmpeg -loglevel error -y -i "$OUT/$N.mp4" -c:v libx264 -preset slow -b:v 1200k -maxrate 1700k -bufsize 3400k -pix_fmt yuv420p \
    -profile:v high -c:a aac -b:a 128k -movflags +faststart "$OUT/$N-web.mp4"
fi
if (( SZ > 100*1024*1024 )); then
  ffmpeg -loglevel error -y -i "$OUT/$N.mp4" -c:v libx264 -preset slow -crf 17 -pix_fmt yuv420p -c:a copy -movflags +faststart "$OUT/$N-confluence.mp4"
fi
ROWS=$(python3 -c "import math; print(max(1, math.ceil(math.ceil($DUR/6)/6)))")
ffmpeg -loglevel error -y -i "$OUT/$N.mp4" -vf "fps=1/6,scale=640:-1,tile=6x$ROWS" -frames:v 1 "$OUT/$N-contact.jpg"
ls -la "$OUT/$N"*; echo "duration ${DUR}s"
