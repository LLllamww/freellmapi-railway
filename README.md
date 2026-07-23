# 🚀 FreeLLMAPI Railway Deployer

**استقرار رایگان FreeLLMAPI روی Railway در ۳ دقیقه!**

---

## ✨ چی هست؟

این پروژه یه **Dockerfile ساده** هست که [FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi) رو روی Railway اجرا می‌کنه.

**نتیجه:** یه API endpoint که **۳۳۹ مدل رایگان** از **۲۸ پروایدر** رو پشت یه API Key واحد قرار میده!

---

## 🎯 چرا ازش استفاده کنی؟

| ویژگی | توضیح |
|-------|-------|
| ✅ **۱۰۰٪ رایگان** | Railway پلن رایگان داره + مدل‌ها رایگانن |
| ✅ **۳۳۹ مدل رایگان** | Gemini, DeepSeek, Mistral, Llama و... |
| ✅ **۲۸ پروایدر** | همه با یه API Key |
| ✅ **سازگار با OpenAI** | هر ابزاری کار می‌کنه |
| ✅ **Smart Router** | خودکار بهترین مدل رو انتخاب می‌کنه |
| ✅ **Auto Failover** | اگه یه پروایدر قطع شه، بعدی وصل می‌شه |

---

## 🚀 راهنمای نصب (۳ دقیقه!)

### مرحله ۱: فورک کن

این ریپازیتوری رو Fork کن به اکانت GitHub خودت.

### مرحله ۲: Railway

1. برو به **[railway.app](https://railway.app)**
2. با GitHub لاگین کن
3. **New Project** → **Deploy from GitHub Repo**
4. ریپازیتوری فورک‌شده رو انتخاب کن

### مرحله ۳: متغیرهای محیطی

حداقل **یکی** از کلیدهای API رو در **Variables** تب Railway پر کن:

```
GOOGLE_API_KEY=AIzaSy...
```

یا:

```
GROQ_API_KEY=gsk_...
```

### مرحله ۴: تمام! 🎉

Railway خودش build و deploy می‌کنه. آدرس API رو از تب **Settings** → **Networking** بگیر.

---

## 📋 کلیدهای API رایگان

| پروایدر | لینک ثبت‌نام | متغیر |
|---------|-------------|--------|
| 🟢 **Google AI Studio** | [aistudio.google.com](https://aistudio.google.com) | `GOOGLE_API_KEY` |
| 🟢 **Groq** | [console.groq.com](https://console.groq.com) | `GROQ_API_KEY` |
| 🟢 **NVIDIA NIM** | [build.nvidia.com](https://build.nvidia.com) | `NVIDIA_NIM_API_KEY` |
| 🟢 **OpenRouter** | [openrouter.ai](https://openrouter.ai) | `OPENROUTER_API_KEY` |
| 🟢 **Mistral** | [console.mistral.ai](https://console.mistral.ai) | `MISTRAL_API_KEY` |
| 🟢 **Cohere** | [dashboard.cohere.com](https://dashboard.cohere.com) | `COHERE_API_KEY` |
| 🟢 **Cloudflare** | [dash.cloudflare.com](https://dash.cloudflare.com) | `CLOUDFLARE_API_TOKEN` |
| 🟢 **OpenCode Zen** | [opencodezen.com](https://opencodezen.com) | `OPENCODE_ZEN_API_KEY` |
| 🟢 **Cerebras** | [cloud.cerebras.ai](https://cloud.cerebras.ai) | `CEREBRAS_API_KEY` |
| 🟢 **Zhipu AI** | [open.bigmodel.cn](https://open.bigmodel.cn) | `ZHIPU_AI_API_KEY` |

**💡 نکته:** فقط **یک کلید** کافیه، ولی هرچی بیشتر بذاری مدل‌های بیشتری داری!

---

## 💻 نحوه استفاده

### با Python

```python
from openai import OpenAI

client = OpenAI(
    api_key="dummy",  # هر چیزی
    base_url="https://YOUR-APP.up.railway.app/v1"
)

response = client.chat.completions.create(
    model="gemini-3.5-flash",
    messages=[{"role": "user", "content": "سلام!"}]
)

print(response.choices[0].message.content)
```

### با cURL

```bash
curl https://YOUR-APP.up.railway.app/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer dummy" \
  -d '{"model":"gemini-3.5-flash","messages":[{"role":"user","content":"سلام"}]}'
```

### با ChatBox / Open WebUI

1. API URL: `https://YOUR-APP.up.railway.app/v1`
2. API Key: `dummy`
3. مدل: `gemini-3.5-flash`

---

## 🏆 مدل‌های پیشنهادی

| مدل | بهترین برای | حافظه |
|-----|------------|-------|
| `gemini-3.5-flash` | همه‌کاره | 1M |
| `deepseek-v4-flash` | کدنویسی | 131K |
| `mistral-large-latest` | تحلیل | 262K |
| `codestral-latest` | برنامه‌نویسی | 256K |
| `llama-4-maverick-17b-128e-instruct` | چت | 131K |
| `command-a-plus-05-2026` | تحقیق | 131K |
| `qwen3-coder-next` | کدنویسی | 262K |

---

## ⚠️ محدودیت‌های Railway Free

- **۵۰۰ ساعت** در ماه (کافیه)
- **۵۱۲MB RAM** (برای FreeLLMAPI کافیه)
- **۱GB Disk**
- اپ after **۶۰ روز** بدون activity خاموش میشه (۱ بار ping بزن کافیه)

---

## 🔧 عیب‌یابی

| مشکل | راه‌حل |
|------|--------|
| Build خطا | Dockerfile رو چک کن |
| ارور 401 | API Key رو درست وارد کن |
| ارور Rate Limit | کلید بیشتری اضافه کن |
| اپ خاموش شد | Railway dashboard → redeploy |

---

## 📁 ساختار پروژه

```
freellmapi-railway/
├── Dockerfile          # Docker build config
├── railway.json        # Railway deployment config
├── Procfile            # Process type
├── .env.example        # Environment variables template
├── .gitignore          # Git ignore
└── README.md           # این فایل
```

---

## 📜 لایسنس

MIT License - همون FreeLLMAPI

---

**ساخته شده با ❤️ برای امیر و جامعه فارسی‌زبان**
