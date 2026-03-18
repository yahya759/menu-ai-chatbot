import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashButton extends StatelessWidget {
  final double buttonHeight;
  final double buttonFontSize;
  final Animation<double> fadeAnimation;
  final VoidCallback onPressed;

  const SplashButton({
    super.key,
    required this.buttonHeight,
    required this.buttonFontSize,
    required this.fadeAnimation,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: SizedBox(
        width: double.infinity,
        height: buttonHeight,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2A2A2A),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            'GET STARTED',
            style: GoogleFonts.montserrat(
              fontSize: buttonFontSize,
              fontWeight: FontWeight.w600,
              letterSpacing: 2.5,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
