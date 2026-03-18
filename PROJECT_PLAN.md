# 🍽️ Menu AI — Restaurant Chatbot

> A smart chatbot that answers customer questions about the menu in natural language — powered by RAG from a TXT file

---

## 📌 Project Idea

The user opens the app and asks anything about the menu:
- "Do you have vegetarian options?"
- "How much is the burger?"
- "What's the cheapest meal?"

The bot responds naturally from `menu.txt` only — no hallucinations, no made-up info.

---

## 🏗️ Architecture

```
Flutter App (Mobile)
      ↓  User question (HTTP POST)
FastAPI Backend
      ↓
LangChain + FAISS  ←  menu.txt
      ↓
OpenRouter API (LLM)
      ↓
Natural language answer
      ↑
Flutter App (displays response)
```

---

## 📁 Project Structure

```
menu_chatbot/
│
├── backend/
│   ├── main.py              # FastAPI app
│   ├── rag.py               # LangChain + FAISS logic
│   ├── menu.txt             # Restaurant menu file
│   └── requirements.txt
│
└── flutter_app/
    └── lib/
        ├── main.dart
        ├── core/
        │   └── constants.dart       # API URL, theme constants
        ├── cubit/
        │   ├── chat_cubit.dart
        │   └── chat_state.dart
        ├── models/
        │   └── message_model.dart
        ├── screens/
        │   ├── splash_screen.dart
        │   └── chat_screen.dart
        └── widgets/
            ├── message_bubble.dart
            └── chat_input.dart
```

---

## 🎨 Flutter UI — Screens

### 1. Splash Screen
- Restaurant name & logo
- Clean animated icon
- Auto-navigate after 2 seconds

### 2. Chat Screen (Main)
- AppBar with restaurant name
- Messages list (user bubble / bot bubble)
- Text input field + send button
- Loading indicator while waiting for response

---

## 🎨 Design Direction

| Element | Decision |
|---------|----------|
| **Theme** | Dark — warm tones (brown/gold) fitting a restaurant vibe |
| **Font** | Cairo (supports Arabic) — modern and readable |
| **Primary Color** | `#C8963E` — warm gold |
| **Background** | `#1A1A1A` — elegant dark |
| **Bot Bubble** | Dark with gold border |
| **User Bubble** | Filled gold |

---

## ⚙️ Backend — Breakdown

### rag.py
```python
# - Load menu.txt
# - Split into chunks
# - HuggingFace Embeddings
# - FAISS Vector Store
# - RetrievalQA Chain
```

### main.py
```python
# POST /chat
# Input:  { "question": "Do you have vegetarian options?" }
# Output: { "answer": "Yes! We have..." }
```

---

## 📦 Dependencies

### Flutter
```yaml
dependencies:
  flutter_bloc: ^8.1.3
  http: ^1.1.0
  google_fonts: ^6.1.0
  flutter_chat_bubble: ^2.0.2
```

### Python
```
fastapi
uvicorn
langchain
langchain-community
faiss-cpu
sentence-transformers
openai        # for OpenRouter
python-dotenv
```

---

## 🗓️ Work Plan

| Day | Task |
|-----|------|
| **Day 1** | ✅ Flutter UI — Splash + Chat Screen complete |
| **Day 2** | ✅ Backend — FastAPI + RAG + menu.txt |
| **Day 3** | ✅ Connect Flutter to Backend + Testing |
| **Day 4** | ✅ Polish + GitHub + Deploy |

---

## 🌐 API Endpoint

```
Base URL (Local):  http://localhost:8000
Base URL (Deploy): https://your-app.onrender.com

POST /chat
Content-Type: application/json

Request:
{
  "question": "Do you have vegetarian options?"
}

Response:
{
  "answer": "Yes! We have falafel for $3 and veggie shawarma for $6..."
}
```

---

## 📝 menu.txt — Example

```
Restaurant Name: Al-Aseel Restaurant

== Starters ==
Hummus - $2
Fattoush - $3
Tabbouleh - $3

== Main Dishes ==
Chicken Shawarma - $7
Meat Shawarma - $9
Grilled Chicken - $10

== Vegetarian ==
Falafel - $4
Veggie Shawarma - $6

== Drinks ==
Fresh Orange Juice - $3
Cola - $2
Water - $1
```

---

## 🚀 First Step

Create the Flutter project:

```bash
flutter create flutter_app
cd flutter_app
```

Add dependencies to `pubspec.yaml`, then start with `chat_screen.dart` 💪

---

*Made with 💛 by Yahya Mosa — Gaza, Palestine 🇵🇸*
