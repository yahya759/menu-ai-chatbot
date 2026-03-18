# 🍽️ Menu AI Chatbot

A Flutter mobile application for a luxury French restaurant (L'Ambroisie) that provides an AI-powered concierge service for dining reservations, menu inquiries, and customer support.

## 📱 Features

- **Splash Screen** - Elegant animated welcome experience with restaurant branding
- **Real-time Chat** - Instant messaging interface with the AI concierge
- **Backend Integration** - Seamless communication with Python/Flask backend API
- **Responsive Design** - Beautiful UI optimized for various screen sizes
- **Error Handling** - User-friendly error messages for network issues

## 🛠️ Technology Stack

| Category | Technology |
|----------|------------|
| **Framework** | Flutter 3.x |
| **Language** | Dart |
| **State Management** | flutter_bloc (Cubit pattern) |
| **HTTP Client** | Dio |
| **State Equality** | Equatable |
| **Fonts** | Google Fonts (Montserrat, Lora) |

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point with BlocProvider
├── core/
│   └── constants.dart            # API endpoints and app constants
├── models/
│   └── message_model.dart        # Message data model
├── cubit/
│   ├── chat_state.dart           # Chat states (Initial, Loading, Loaded, Error)
│   └── chat_cubit.dart          # Chat logic with Dio HTTP integration
├── screens/
│   ├── splash_screen.dart        # Animated splash screen
│   └── chat_screen.dart          # Main chat interface
└── widgets/
    ├── message_bubble.dart       # Chat message bubble widget
    ├── chat_input.dart           # Message input field
    ├── typing_indicator.dart    # Typing animation
    ├── date_divider.dart        # Date separator
    └── splash_*.dart            # Splash screen components
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.x or higher
- Dart SDK 3.x or higher
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yahya759/menu-ai-chatbot.git
   cd menu-ai-chatbot
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build APK

```bash
flutter build apk --debug
```

## 🔌 API Integration

The app connects to a backend API hosted on Render:

- **Base URL**: `https://menu-chatbot-backend.onrender.com`
- **Endpoint**: `/chat`
- **Method**: POST
- **Request Body**: `{ "question": "your message" }`
- **Response**: `{ "answer": "bot response" }`

### API Timeout Configuration

- **Connect Timeout**: 30 seconds
- **Receive Timeout**: 60 seconds

> ⚠️ **Note**: The free-tier backend may take 20-30 seconds for the first request after a period of inactivity (cold start).

## 🎨 UI/UX Design

### Color Scheme

| Color | Hex Code | Usage |
|-------|----------|-------|
| Primary | `#C8963E` | Gold accent, restaurant branding |
| Dark | `#1A1A1A` | User message bubbles |
| Light | `#FFFFFF` | Bot message bubbles |
| Background | `#F2F0EB` | Chat background |
| Success | `#4CAF50` | Online status indicator |

### Typography

- **Headings**: Montserrat (Bold)
- **Body Text**: Lora (Regular/Italic)
- **Timestamps**: Montserrat (Light)

## 🐛 Known Issues

- First API request may be slow due to Render free tier cold start
- iOS may require additional configuration for network requests to onrender.com

## 📄 License

This project is proprietary and confidential. All rights reserved.

## 👤 Author

- **GitHub**: [yahya759](https://github.com/yahya759)
