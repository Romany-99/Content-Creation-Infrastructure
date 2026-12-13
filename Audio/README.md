# Audio — الصوت والتعليق

المرحلة التانية: النص يبقى صوت، والصوت يتنضّف، والغنا يتفصل عن الموسيقى.

## الأدوات

| الأداة | بتعمل إيه | الرخصة | لينك |
|---|---|---|---|
| Piper (piper1-gpl) | تعليق عربي وإنجليزي محلي وسريع، من غير إنترنت | GPL-3.0 | https://github.com/OHF-Voice/piper1-gpl |
| espeak-ng | نطق أساسي لكل اللغات، خفيف جدًا، للمعاينة السريعة | GPL-3.0 | https://github.com/espeak-ng/espeak-ng |
| edge-tts | أصوات مصرية طبيعية (سلمى / شاكر) | LGPL-3.0 | https://github.com/rany2/edge-tts |
| pydub | قص ودمج ورفع/خفض الصوت بكود بايثون | MIT | https://github.com/jiaaro/pydub |
| python-audio-separator | يفصل الغنا عن الموسيقى (ستيمات) | MIT | https://github.com/nomadkaraoke/python-audio-separator |
| openai/whisper | تحويل الكلام لنص (للترجمة) | MIT | https://github.com/openai/whisper |
| faster-whisper | نفس الحاجة بس أسرع على المعالج | MIT | https://github.com/SYSTRAN/faster-whisper |
| whisper.cpp | نفس الحاجة بـ C++ على المعالج | MIT | https://github.com/ggml-org/whisper.cpp |

### تحذير مهم عن edge-tts

أصواته مصرية وحلوة، بس هو بيكلم خدمة "القراءة بصوت عالي" بتاعة متصفح Edge، ودي **مش API رسمي** ومايكروسوفت مش بتقول إنه مسموح للاستخدام التجاري (شوف ردود مايكروسوفت: https://learn.microsoft.com/en-us/answers/questions/6053926/where-can-i-obtain-written-licensing-clarification).
يعني: مناسب للمعاينة والتجارب، ومش مضمون لفيديو عليه إعلانات. للنشر التجاري استخدم Azure Speech (نفس الأصوات، فيه حد مجاني شهري) أو Piper المحلي.

## القوالب

- `tts_piper.sh` — نص -> WAV/MP3 بتعليق، مع ظبط مستوى الصوت.
- `clean_voice.sh` — يشيل الضوضاء، يظبط المستوى (EBU R128)، ويقص السكوت من أول وآخر التسجيل.
