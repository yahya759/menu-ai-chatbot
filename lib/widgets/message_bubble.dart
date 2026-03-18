import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final double screenWidth;
  final double screenHeight;

  const MessageBubble({
    super.key,
    required this.message,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Padding(
      padding: EdgeInsets.only(bottom: screenHeight * 0.005),
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: screenWidth * 0.72),
            decoration: BoxDecoration(
              color: isUser ? const Color(0xFF1A1A1A) : Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isUser ? 16 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 16),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04,
              vertical: screenHeight * 0.015,
            ),
            child: _buildMessageText(),
          ),
          SizedBox(height: screenHeight * 0.005),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message.time,
                style: GoogleFonts.montserrat(
                  fontSize: screenWidth * 0.025,
                  color: Colors.black38,
                ),
              ),
              if (isUser && message.delivered) ...[
                SizedBox(width: screenWidth * 0.01),
                Icon(
                  Icons.done,
                  size: screenWidth * 0.03,
                  color: Colors.black38,
                ),
              ],
            ],
          ),
          SizedBox(height: screenHeight * 0.01),
        ],
      ),
    );
  }

  Widget _buildMessageText() {
    if (!message.isUser && message.text.contains("L'Ambroisie")) {
      final parts = message.text.split("L'Ambroisie");
      return Text.rich(
        TextSpan(
          style: GoogleFonts.lora(
            fontSize: screenWidth * 0.035,
            color: Colors.black87,
            height: 1.5,
          ),
          children: [
            TextSpan(text: parts[0]),
            const TextSpan(
              text: "L'Ambroisie",
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            if (parts.length > 1) TextSpan(text: parts[1]),
          ],
        ),
      );
    }

    return Text(
      message.text,
      style: message.isUser
          ? GoogleFonts.lora(
              fontSize: screenWidth * 0.035,
              color: Colors.white,
              height: 1.5,
            )
          : GoogleFonts.lora(
              fontSize: screenWidth * 0.035,
              color: Colors.black87,
              height: 1.5,
            ),
    );
  }
}
