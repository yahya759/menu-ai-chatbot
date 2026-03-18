import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashTitle extends StatelessWidget {
  final double titleFontSize;
  final double subtitleFontSize;
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;

  const SplashTitle({
    super.key,
    required this.titleFontSize,
    required this.subtitleFontSize,
    required this.fadeAnimation,
    required this.slideAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // "Welcome to"
        FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: Text(
              'Welcome to',
              style: GoogleFonts.cormorantGaramond(
                fontSize: titleFontSize,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),

        SizedBox(height: 4),

        // Restaurant name
        FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: Text(
              "L'Ambroisie",
              style: GoogleFonts.cormorantGaramond(
                fontSize: subtitleFontSize,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFC8963E),
                fontStyle: FontStyle.italic,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
