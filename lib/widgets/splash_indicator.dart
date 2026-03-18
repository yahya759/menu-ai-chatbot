import 'package:flutter/material.dart';

class SplashIndicator extends StatelessWidget {
  final double indicatorWidth;
  final Animation<double> fadeAnimation;

  const SplashIndicator({
    super.key,
    required this.indicatorWidth,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Container(
        width: indicatorWidth,
        height: 3,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          gradient: const LinearGradient(
            colors: [Color(0xFFC8963E), Color(0xFF6B4E1F)],
          ),
        ),
      ),
    );
  }
}
