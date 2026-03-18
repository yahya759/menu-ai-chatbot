import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DateDivider extends StatelessWidget {
  final String label;
  final double screenWidth;

  const DateDivider({
    super.key,
    required this.label,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Colors.black12)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
          child: Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: screenWidth * 0.025,
              color: Colors.black38,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Colors.black12)),
      ],
    );
  }
}
