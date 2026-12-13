#!/usr/bin/env bash
# kids_story_clip.sh — صورة + تعليق + ترجمة -> فيديو رأسّي 1080x1920 جاهز للنشر.
#
# بيعمل: خلفية ناعمة + الكاراكتر بزووم هادي + التعليق + الترجمة مكتوبة.
# محتاج ffmpeg بس (وملف ترجمة .ass أو .srt).
#
# الاستخدام:
#   ./kids_story_clip.sh -i cutout.png -a narration.mp3 -s subs.ass -o clip.mp4
#   ./kids_story_clip.sh -i cutout.png -a narration.mp3 -s subs.srt -o clip.mp4 -b bg.png
#
# -i  صورة الكاراكتر (PNG شفاف أحسن، من Visuals/cutout.py)
# -a  ملف التعليق الصوتي
# -s  الترجمة
# -b  خلفية جاهزة (اختياري: لو مش موجودة بيتعمل خلفية من الصورة نفسها)
set -euo pipefail

IMG=""; AUD=""; SUBS=""; OUT="clip.mp4"; BG=""
while [[ ${#} -gt 0 ]]; do
  case "${1}" in
    -i) IMG="${2}"; shift 2;;
    -a) AUD="${2}"; shift 2;;
    -s) SUBS="${2}"; shift 2;;
    -o) OUT="${2}"; shift 2;;
    -b) BG="${2}"; shift 2;;
    *) echo "خيار غير معروف: ${1}" >&2; exit 2;;
  esac
done
[[ -z "${IMG}" || -z "${AUD}" || -z "${SUBS}" ]] && { echo "محتاج -i و -a و -s" >&2; exit 2; }

DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "${AUD}")
FRAMES=$(python3 -c "print(int(round(float('${DUR}')*30)))")

if [[ -z "${BG}" ]]; then
  BG="$(mktemp -d)/bg.png"
  ffmpeg -hide_banner -loglevel error -y -i "${IMG}" \
    -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=40:2,eq=brightness=-0.05" \
    -frames:v 1 "${BG}"
fi

ffmpeg -hide_banner -loglevel error -y \
  -loop 1 -i "${BG}" -loop 1 -i "${IMG}" -i "${AUD}" \
  -filter_complex "[1:v]format=rgba,scale=1000:-1,zoompan=z='min(zoom+0.0006,1.10)':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=${FRAMES}:s=1000x1000:fps=30,format=rgba[fg];[0:v]scale=1080:1920[bgv];[bgv][fg]overlay=(W-w)/2:(H-h)/2-40[ov];[ov]ass=${SUBS}[vout]" \
  -map "[vout]" -map 2:a -t "${DUR}" -r 30 \
  -c:v libx264 -preset veryfast -crf 22 -pix_fmt yuv420p \
  -c:a aac -b:a 128k -movflags +faststart "${OUT}"

echo "جاهز: ${OUT} (${DUR} ثانية، 1080x1920)"
