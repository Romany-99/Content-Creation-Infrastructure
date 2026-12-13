# Visuals — الصور

المرحلة التالتة: توليد الصور، وقص الكاراكتر من الخلفية، وتركيب المشهد.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | لينك |
|---|---|---|---|
| diffusers (Hugging Face) | مكتبة توليد وتعديل صور بموديلات مفتوحة | Apache-2.0 | https://github.com/huggingface/diffusers |
| ComfyUI | واجهة عقدية لتوليد الصور، تشتغل على كارت شاشة أو معالج | GPL-3.0 | https://github.com/Comfy-Org/ComfyUI |
| stable-diffusion.cpp | توليد صور من غير كارت شاشة (CPU) | MIT | https://github.com/leejet/stable-diffusion.cpp |
| rembg | يقص الموضوع من الخلفية ويديك PNG شفاف | MIT | https://github.com/danielgatis/rembg |

## القالب

`cutout.py` بيقص أي كاراكتر من صورة ويحطه على خلفية تانية، وبيطلّع PNG شفاف كمان:

```bash
python3 cutout.py --image character.png --out cutout.png
python3 cutout.py --image character.png --background bg.png --out scene.png
```

ده اللي بيخلّي الكاراكتر يتحرك في الفيديو بدل ما يكون صورة ثابتة على خلفيتها الأصلية.
