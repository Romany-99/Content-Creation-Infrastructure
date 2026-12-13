#!/usr/bin/env bash
# clean_voice.sh — تنظيف تسجيل صوتي: شيل الضوضاء، ظبط المستوى، اقص السكوت.
#
# الاستخدام:
#   ./clean_voice.sh input.wav output.wav
#   ./clean_voice.sh input.mp3 output.mp3 --denoise
set -euo pipefail

IN="${1:?محتاج ملف الدخل}"; OUT="${2:?محتاج ملف الخرج}"; DENOISE=0
[[ "${3:-}" == "--denoise" ]] && DENOISE=1

FILTERS="highpass=f=80,silenceremove=start_periods=1:start_threshold=-45dB:start_silence=0.1"
if [[ ${DENOISE} -eq 1 ]]; then
  FILTERS="afftdn=nf=-25,${FILTERS}"
fi
FILTERS="${FILTERS},loudnorm=I=-16:TP=-1.5:LRA=11"

ffmpeg -hide_banner -loglevel error -y -i "${IN}" -af "${FILTERS}" "${OUT}"
echo "جاهز: ${OUT} (مستوى -16 LUFS، سكوت مشدود)"
