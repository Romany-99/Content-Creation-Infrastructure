#!/usr/bin/env python3
# cutout.py — قص الموضوع من الصورة وحطه على خلفية تانية.
#
# مرة واحدة: pip install "rembg[cpu]" pillow
#
# الاستخدام:
#   python3 cutout.py --image character.png --out cutout.png
#   python3 cutout.py --image character.png --background bg.png --out scene.png
#
# المخرجات: PNG شفاف، ولو في خلفية: صورة مركّبة.
from PIL import Image
import argparse

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--image", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--background")
    a = ap.parse_args()

    from rembg import remove, new_session
    src = Image.open(a.image)
    cut = remove(src, session=new_session("u2net"))
    cut.save(a.out)
    print("PNG شفاف:", a.out, cut.size)

    if a.background:
        bg = Image.open(a.background).convert("RGB")
        scale = min(bg.width / cut.width, bg.height / cut.height) * 0.9
        fg = cut.resize((int(cut.width * scale), int(cut.height * scale)), Image.LANCZOS)
        x = (bg.width - fg.width) // 2
        y = (bg.height - fg.height) // 2
        bg.paste(fg, (x, y), fg)
        bg.save(a.out)
        print("مركّب على الخلفية:", a.out, bg.size)

if __name__ == "__main__":
    main()
