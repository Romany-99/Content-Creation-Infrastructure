#!/usr/bin/env bash
# tts_piper.sh — نص -> صوت تعليق بـ Piper (محلي، مجاني، من غير إنترنت).
#
# مرة واحدة:
#   pip install piper-tts
#   python3 -m piper.download_voices ar_JO-kareem-medium en_US-lessac-medium
#
# الاستخدام:
#   ./tts_piper.sh -t "كان في أرنب صغير" -v ar_JO-kareem-medium -o out.wav
#   ./tts_piper.sh -f script.txt -v en_US-lessac-medium -o out.wav --mp3
set -euo pipefail

TEXT=""; FILE=""; VOICE="ar_JO-kareem-medium"; OUT="out.wav"; MP3=0
while [[ ${#} -gt 0 ]]; do
  case "${1}" in
    -t) TEXT="${2}"; shift 2;;
    -f) FILE="${2}"; shift 2;;
    -v) VOICE="${2}"; shift 2;;
    -o) OUT="${2}"; shift 2;;
    --mp3) MP3=1; shift;;
    *) echo "خيار غير معروف: ${1}" >&2; exit 2;;
  esac
done

[[ -n "${FILE}" ]] && TEXT="$(cat "${FILE}")"
[[ -z "${TEXT}" ]] && { echo "محتاج -t نص أو -f ملف" >&2; exit 2; }

TMP="$(mktemp -d)"
printf '%s' "${TEXT}" | python3 -m piper --model "${VOICE}" --output_file "${TMP}/raw.wav"

# ظبط المستوى لمعيار النشر (-16 LUFS) وشيل السكوت الزيادة
ffmpeg -hide_banner -loglevel error -y -i "${TMP}/raw.wav" \
  -af "silenceremove=start_periods=1:start_threshold=-45dB,loudnorm=I=-16:TP=-1.5:LRA=11" \
  "${OUT}"

if [[ ${MP3} -eq 1 ]]; then
  ffmpeg -hide_banner -loglevel error -y -i "${OUT}" -c:a libmp3lame -q:a 3 "${OUT%.*}.mp3"
  echo "جاهز: ${OUT%.*}.mp3"
else
  echo "جاهز: ${OUT}"
fi
rm -rf "${TMP}"
