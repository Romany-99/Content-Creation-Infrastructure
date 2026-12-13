#!/usr/bin/env python3
# story_script.py — من فكرة خام لسكريبت مشاهد وجُمل تعليق.
#
# بيشتغل مع Ollama المحلي (مجاني، من غير إنترنت بعد ما تنزّل الموديل).
# لو Ollama مش شغّال، بيطلّع نفس الهيكل فاضي عشان تكمّل عليه.
#
# الاستخدام:
#   ollama pull qwen2.5:3b
#   python3 story_script.py --idea "أرنب بيلاقي جزرة كبيرة" --out story.json
#
# المخرجات: JSON فيه title / lesson / scenes[{image_prompt, narration}]
import argparse, json, sys, urllib.request

PROMPT = """أنت كاتب حكايات أطفال بالعامية المصرية.
اكتب حكاية قصيرة عن: {idea}

رجّع JSON فقط بالشكل ده، من غير أي كلام تاني:
{{
  "title": "عنوان قصير",
  "lesson": "العبرة في جملة واحدة",
  "scenes": [
    {{"image_prompt": "وصف بالإنجليزي لصورة المشهد، تفصيلي وبسيط للأطفال",
      "narration": "جملة التعليق بالعامية المصرية، قصيرة ومفهومة لطفل"}}
  ]
}}
خليها من 5 لـ 8 مشاهد، وكل جملة تعليق متبقاش أطول من 15 كلمة."""

def ask_ollama(model, prompt, host="http://127.0.0.1:11434"):
    body = json.dumps({"model": model, "prompt": prompt, "stream": False,
                       "format": "json", "options": {"temperature": 0.8}}).encode()
    req = urllib.request.Request(host + "/api/generate", data=body,
                                 headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=600) as r:
        return json.loads(r.read().decode())["response"]

def skeleton(idea):
    return {"title": idea, "lesson": "", "scenes": [
        {"image_prompt": "", "narration": ""} for _ in range(5)]}

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--idea", required=True)
    ap.add_argument("--out", default="story.json")
    ap.add_argument("--model", default="qwen2.5:3b")
    a = ap.parse_args()
    try:
        raw = ask_ollama(a.model, PROMPT.format(idea=a.idea))
        story = json.loads(raw)
        print("سكريبت جاهز:", len(story.get("scenes", [])), "مشاهد")
    except Exception as e:
        print("Ollama مش متاح:", e, "- طلّعت هيكل فاضي تكمّل عليه.", file=sys.stderr)
        story = skeleton(a.idea)
    json.dump(story, open(a.out, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    print("اتحفظ في", a.out)

if __name__ == "__main__":
    main()
