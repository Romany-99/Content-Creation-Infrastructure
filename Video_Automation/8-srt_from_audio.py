#!/usr/bin/env python3
# srt_from_audio.py — يطلّع ملف SRT من ملف صوت باستخدام faster-whisper.
#
# مرة واحدة: pip install faster-whisper
# الاستخدام:
#   python3 srt_from_audio.py audio.wav subs.srt ar
import sys
from faster_whisper import WhisperModel

def ts(t):
    h = int(t // 3600); m = int((t % 3600) // 60); s = int(t % 60); ms = int((t - int(t)) * 1000)
    return "%02d:%02d:%02d,%03d" % (h, m, s, ms)

def main():
    audio, out = sys.argv[1], sys.argv[2]
    lang = sys.argv[3] if len(sys.argv) > 3 else "ar"
    model = WhisperModel("small", device="cpu", compute_type="int8")
    segments, info = model.transcribe(audio, language=lang, vad_filter=True)
    n = 0
    with open(out, "w", encoding="utf-8") as f:
        for i, seg in enumerate(segments, 1):
            f.write("%d\n%s --> %s\n%s\n\n" % (i, ts(seg.start), ts(seg.end), seg.text.strip()))
            n += 1
    print("ترجمة:", out, n, "سطر")

if __name__ == "__main__":
    main()
