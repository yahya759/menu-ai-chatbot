import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final double screenWidth;
  final double screenHeight;

  const ChatInput({
    super.key,
    required this.controller,
    required this.onSend,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  Widget build(BuildContext context) {
    final inputHeight = screenHeight * 0.055;
    final buttonSize = screenWidth * 0.11;
    final buttonIconSize = screenWidth * 0.05;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenHeight * 0.015,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // + button
            Container(
              width: screenWidth * 0.09,
              height: screenWidth * 0.09,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: Icon(
                Icons.add,
                color: Colors.black45,
                size: screenWidth * 0.055,
              ),
            ),
            SizedBox(width: screenWidth * 0.02),

            // Text field
            Expanded(
              child: Container(
                height: inputHeight,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F0EB),
                  borderRadius: BorderRadius.circular(inputHeight / 2),
                ),
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        onSubmitted: (_) => onSend(),
                        style: GoogleFonts.lora(
                          fontSize: screenWidth * 0.035,
                          color: Colors.black87,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Write your message...',
                          hintStyle: GoogleFonts.lora(
                            fontSize: screenWidth * 0.035,
                            color: Colors.black38,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.mic_none,
                      color: Colors.black38,
                      size: screenWidth * 0.05,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(width: screenWidth * 0.02),

            // Send button
            GestureDetector(
              onTap: onSend,
              child: Container(
                width: buttonSize,
                height: buttonSize,
                decoration: const BoxDecoration(
                  color: Color(0xFF1A1A1A),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: buttonIconSize,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
