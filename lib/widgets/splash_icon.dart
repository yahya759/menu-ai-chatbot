import 'package:flutter/material.dart';

class SplashIcon extends StatelessWidget {
  final double iconSize;
  final double iconBorderWidth;
  final Animation<double> fadeAnimation;

  const SplashIcon({
    super.key,
    required this.iconSize,
    required this.iconBorderWidth,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Container(
        width: iconSize,
        height: iconSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFC8963E),
            width: iconBorderWidth,
          ),
          color: Colors.transparent,
        ),
        child: Icon(
          Icons.restaurant,
          color: const Color(0xFFC8963E),
          size: iconSize * 0.42,
        ),
      ),
    );
  }
}
