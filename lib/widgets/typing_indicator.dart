import 'package:flutter/material.dart';

class TypingIndicator extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;

  const TypingIndicator({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenHeight * 0.015),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.04,
              vertical: screenHeight * 0.015,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(children: List.generate(3, (i) => _dot(i, screenWidth))),
          ),
        ],
      ),
    );
  }

  Widget _dot(int index, double screenWidth) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + index * 200),
      builder: (_, value, __) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.005),
          width: screenWidth * 0.015,
          height: screenWidth * 0.015,
          decoration: BoxDecoration(
            color: Colors.black38.withOpacity(0.4 + value * 0.6),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}
