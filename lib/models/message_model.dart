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
