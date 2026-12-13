#!/usr/bin/env bash
# burn_subs.sh — ترجمة من الصوت ب whisper واكتبها على الفيديو (عربي مظبوط الشكل).
#
# مرة واحدة: pip install faster-whisper
#
# الاستخدام:
#   ./burn_subs.sh input.mp4 out.mp4 --lang ar
#
# ملاحظة: الترجمة بتتكتب بـ libass وده بيظبط شكل الحروف العربية
# (اتصال الحروف واتجاه الكتابة) من غير أي معالجة زيادة.
set -euo pipefail

IN="${1:?محتاج فيديو الدخل}"; OUT="${2:?محتاج فيديو الخرج}"; LANG_CODE="ar"
shift 2 || true
while [[ ${#} -gt 0 ]]; do
  case "${1}" in --lang) LANG_CODE="${2}"; shift 2;; *) shift;; esac
done

TMP="$(mktemp -d)"
ffmpeg -hide_banner -loglevel error -y -i "${IN}" -ac 1 -ar 16000 "${TMP}/audio.wav"

python3 "$(dirname "${0}")/srt_from_audio.py" "${TMP}/audio.wav" "${TMP}/subs.srt" "${LANG_CODE}"

ffmpeg -hide_banner -loglevel error -y -i "${IN}" \
  -vf "subtitles=${TMP}/subs.srt:force_style='FontName=Noto Sans Arabic,FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00302010,BorderStyle=1,Outline=3,Alignment=2,MarginV=60'" \
  -c:a copy "${OUT}"
echo "جاهز: ${OUT}"
rm -rf "${TMP}"
