import 'package:equatable/equatable.dart';
import '../models/message_model.dart';

// 4 states:
// ChatInitial   → app just opened, no messages
// ChatLoading   → waiting for API response (show typing indicator)
// ChatLoaded    → got response, show messages
// ChatError     → something went wrong, show error message

abstract class ChatState extends Equatable {
  final List<MessageModel> messages;
  const ChatState({required this.messages});

  @override
  List<Object?> get props => [messages];
}

class ChatInitial extends ChatState {
  const ChatInitial({required super.messages});
}

class ChatLoading extends ChatState {
  const ChatLoading({required super.messages});
}

class ChatLoaded extends ChatState {
  const ChatLoaded({required super.messages});
}

class ChatError extends ChatState {
  final String error;

  const ChatError({required super.messages, required this.error});

  @override
  List<Object?> get props => [messages, error];
}
