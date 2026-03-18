import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../core/constants.dart';
import '../models/message_model.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  ChatCubit()
    : super(
        ChatInitial(
          messages: const [
            MessageModel(
              text:
                  "Good afternoon. Welcome to L'Ambroisie. How may our concierge assist you with your dining arrangements today?",
              isUser: false,
              time: '12:05 PM',
            ),
          ],
        ),
      );

  Future<void> sendMessage(String question) async {
    // Get current time formatted
    final now = DateTime.now();
    final formatted =
        '${now.hour > 12
            ? now.hour - 12
            : now.hour == 0
            ? 12
            : now.hour}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';

    // 1. Add user message to list
    final updatedMessages = List<MessageModel>.from(state.messages)
      ..add(
        MessageModel(
          text: question,
          isUser: true,
          time: formatted,
          delivered: false,
        ),
      );

    emit(ChatLoading(messages: updatedMessages));

    try {
      // 2. POST to /chat with { "question": question }
      final response = await _dio.post(
        AppConstants.chatEndpoint,
        data: {'question': question},
      );

      // 3. Parse response["answer"]
      final answer = response.data['answer'] as String;

      // 4. Add bot message
      final botNow = DateTime.now();
      final botFormatted =
          '${botNow.hour > 12
              ? botNow.hour - 12
              : botNow.hour == 0
              ? 12
              : botNow.hour}:${botNow.minute.toString().padLeft(2, '0')} ${botNow.hour >= 12 ? 'PM' : 'AM'}';

      final botMessages = List<MessageModel>.from(updatedMessages)
        ..add(MessageModel(text: answer, isUser: false, time: botFormatted));

      emit(ChatLoaded(messages: botMessages));
    } on DioException catch (e) {
      // 5. Handle Dio errors
      String msg = 'Connection error';

      if (e.type == DioExceptionType.connectionTimeout) {
        msg = 'Request timed out';
      } else if (e.type == DioExceptionType.receiveTimeout) {
        msg = 'Server took too long to respond. Please try again.';
      } else if (e.response?.statusCode == 500) {
        msg = 'Server error. Please try again later.';
      } else if (e.type == DioExceptionType.connectionError) {
        msg = 'Unable to connect. Check your internet connection.';
      }

      emit(ChatError(messages: updatedMessages, error: msg));
    } catch (e) {
      emit(
        ChatError(
          messages: updatedMessages,
          error: 'An unexpected error occurred.',
        ),
      );
    }
  }
}
