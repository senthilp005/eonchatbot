import requests
from django.http import JsonResponse

# Rasa server URL
RASA_URL = "http://localhost:5005/webhooks/rest/webhook"

# OpenRouter config
OPENROUTER_API_KEY = "YOUR_OPENROUTER_KEY"
LLM_MODEL = "meta-llama/llama-3-8b-instruct"

def chatbot_response(request):
    if request.method == "POST":
        user_message = request.POST.get("message")
        lang = request.POST.get("lang", "en")  # en, ta, hi

        # 1. First try Rasa
        try:
            rasa_resp = requests.post(
                RASA_URL,
                json={"sender": "user", "message": user_message},
                timeout=10
            )
            rasa_data = rasa_resp.json()

            if rasa_data and rasa_data[0].get("text"):
                return JsonResponse({"reply": rasa_data[0]["text"]})
        except Exception as e:
            print("⚠️ Rasa error:", e)

        # 2. If Rasa fails → fallback to LLM
        try:
            headers = {
                "Authorization": f"Bearer {OPENROUTER_API_KEY}",
                "HTTP-Referer": "https://your-site-url.com",  # replace with your domain
                "X-Title": "EON Chatbot",
                "Content-Type": "application/json"
            }

            messages = [
                {
                    "role": "system",
                    "content": f"Respond in {'Hindi' if lang=='hi' else 'Tamil' if lang=='ta' else 'English'}."
                },
                {"role": "user", "content": user_message}
            ]

            llm_resp = requests.post(
                "https://openrouter.ai/api/v1/chat/completions",
                headers=headers,
                json={
                    "model": LLM_MODEL,
                    "messages": messages,
                    "temperature": 0.7,
                    "max_tokens": 250
                },
                timeout=20
            )

            llm_data = llm_resp.json()
            answer = llm_data["choices"][0]["message"]["content"].strip()
            return JsonResponse({"reply": answer})

        except Exception as e:
            print("⚠️ LLM error:", e)
            return JsonResponse({"reply": "⚠️ Sorry, I couldn’t process that right now."})
def test_api(request):
    return JsonResponse({"status": "Backend is working!"})