# 🔗 Flutter ↔ Backend Integration Plan
> Using Dio for API calls — read this before writing any code.

---

## 📦 Dependencies

Add to `pubspec.yaml`:
```yaml
dependencies:
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  dio: ^5.4.0
  google_fonts: ^6.1.0
```

---

## 📁 Files to Create

```
lib/
├── main.dart                     ← setup BlocProvider + MaterialApp
├── core/
│   └── constants.dart            ← baseUrl, colors, strings
├── models/
│   └── message_model.dart        ← data class for a single message
├── cubit/
│   ├── chat_state.dart           ← ChatInitial, Loading, Loaded, Error
│   └── chat_cubit.dart           ← sendMessage() using Dio
└── screens/
    ├── splash_screen.dart        ← ✅ Done — navigate to ChatScreen
    └── chat_screen.dart          ← ✅ Done — connect to BlocBuilder
```

---

## 🌐 constants.dart

```dart
class AppConstants {
  static const String baseUrl = 'https://menu-chatbot-backend.onrender.com';
  static const String chatEndpoint = '/chat';
  static const String restaurantName = "L'Ambroisie";
  static const String conciergeStatus = 'CONCIERGE ONLINE';
}
```

---

## 💬 message_model.dart

```dart
class MessageModel {
  final String text;
  final bool isUser;
  final String time;
  final bool delivered;

  const MessageModel({
    required this.text,
    required this.isUser,
    required this.time,
    this.delivered = false,
  });

  MessageModel copyWith({bool? delivered}) => MessageModel(
        text: text,
        isUser: isUser,
        time: time,
        delivered: delivered ?? this.delivered,
      );
}
```

---

## 🔄 chat_state.dart

```dart
// 4 states:
// ChatInitial   → app just opened, no messages
// ChatLoading   → waiting for API response (show typing indicator)
// ChatLoaded    → got response, show messages
// ChatError     → something went wrong, show error message

abstract class ChatState {
  final List<MessageModel> messages;
  const ChatState({required this.messages});
}

class ChatInitial extends ChatState { ... }
class ChatLoading extends ChatState { ... }
class ChatLoaded  extends ChatState { ... }
class ChatError   extends ChatState {
  final String error;        // ← show this in a SnackBar
  ...
}
```

---

## ⚙️ chat_cubit.dart — Dio Implementation

```dart
// Dio setup
final Dio _dio = Dio(BaseOptions(
  baseUrl: AppConstants.baseUrl,
  connectTimeout: const Duration(seconds: 30),
  receiveTimeout: const Duration(seconds: 60),  // ← important! Render cold start = slow
  headers: {'Content-Type': 'application/json'},
));

// sendMessage()
Future<void> sendMessage(String question) async {
  // 1. Add user message to list
  // 2. emit ChatLoading (triggers typing indicator in UI)
  // 3. POST to /chat with { "question": question }
  // 4. On success → parse response["answer"] → add bot message
  // 5. emit ChatLoaded
  // 6. On DioException → emit ChatError with friendly message
}
```

### Request Body
```json
{ "question": "Do you have vegetarian options?" }
```

### Success Response
```json
{ "answer": "Yes! We have falafel for $4..." }
```

### Parse answer
```dart
final answer = response.data['answer'] as String;
```

---

## ⚠️ Dio Error Handling

```dart
on DioException catch (e) {
  String msg = 'Connection error';

  if (e.type == DioExceptionType.connectionTimeout) msg = 'Request timed out';
  if (e.type == DioExceptionType.receiveTimeout)    msg = 'Server took too long';
  if (e.response?.statusCode == 500)                msg = 'Server error';

  emit(ChatError(messages: state.messages, error: msg));
}
```

---

## 🖥️ chat_screen.dart — BlocBuilder

Wrap your messages list with:
```dart
BlocConsumer<ChatCubit, ChatState>(
  listener: (context, state) {
    // Show SnackBar on error
    if (state is ChatError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.error)),
      );
    }
  },
  builder: (context, state) {
    final messages = state.messages;
    final isLoading = state is ChatLoading;

    return Column(
      children: [
        // messages list → use messages variable
        // typing indicator → show if isLoading == true
        // input bar → on send: context.read<ChatCubit>().sendMessage(text)
      ],
    );
  },
)
```

---

## 🚀 main.dart

```dart
BlocProvider(
  create: (_) => ChatCubit(),
  child: MaterialApp(
    home: SplashScreen(),
  ),
)
```

---

## 🔁 splash_screen.dart — Navigate to Chat

```dart
// After animation completes:
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (_) => const ChatScreen()),
);
```

---

## ⚠️ Important Notes

| Note | Detail |
|------|--------|
| **Cold Start** | Render free tier ينام بعد 15 دقيقة — أول request بياخد 20-30 ثانية |
| **Timeout** | حط `receiveTimeout: 60s` عشان ما يفشل بسبب cold start |
| **Android** | أضف في `AndroidManifest.xml`: `<uses-permission android:name="android.permission.INTERNET"/>` |
| **iOS** | أضف في `Info.plist` استثناء لـ `onrender.com` |

---

## ✅ Build Order

```
1. constants.dart
2. message_model.dart
3. chat_state.dart
4. chat_cubit.dart
5. main.dart          ← wrap with BlocProvider
6. splash_screen.dart ← add navigation to ChatScreen
7. chat_screen.dart   ← replace mock data with BlocBuilder
```
