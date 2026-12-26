#!/usr/bin/env bash
# Periodically refresh live satellite imagery and regenerate the compressed MP4 loop.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${SCRIPT_DIR}/assets/images/satellite"
GIF="${OUT_DIR}/mimictpw_global2_latestfp.gif"
MP4="${OUT_DIR}/mimictpw_global2_latestfp.mp4"
POSTER="${OUT_DIR}/mimictpw_global2_latestfp.poster.jpg"

mkdir -p "${OUT_DIR}"
curl -fsSL "https://tropic.ssec.wisc.edu/real-time/mtpw2/webAnims/tpw_nrl_colors/global2/mimictpw_global2_latest.gif" -o "${GIF}"

if command -v ffmpeg >/dev/null 2>&1; then
  ffmpeg -y -loglevel error -i "${GIF}" \
    -movflags +faststart \
    -pix_fmt yuv420p \
    -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" \
    -c:v libx264 -crf 24 -preset medium \
    "${MP4}"
  ffmpeg -y -loglevel error -i "${GIF}" -frames:v 1 -q:v 4 "${POSTER}"
fi
