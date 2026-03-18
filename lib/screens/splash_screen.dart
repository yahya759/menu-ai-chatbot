import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/splash_icon.dart';
import '../widgets/splash_title.dart';
import '../widgets/splash_button.dart';
import '../widgets/splash_indicator.dart';
import 'chat_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIcon;
  late Animation<double> _fadeTitle;
  late Animation<double> _fadeSubtitle;
  late Animation<double> _fadeButton;
  late Animation<Offset> _slideTitle;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _fadeIcon = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    _fadeTitle = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.5, curve: Curves.easeIn),
      ),
    );

    _slideTitle = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.2, 0.5, curve: Curves.easeOut),
          ),
        );

    _fadeSubtitle = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.easeIn),
      ),
    );

    _fadeButton = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _navigateToChat() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;
    final screenWidth = size.width;

    // Responsive sizing values
    final iconSize = screenWidth * 0.18;
    final iconBorderWidth = screenWidth * 0.004;
    final topSpacing = screenHeight * 0.08;
    final titleFontSize = screenWidth * 0.08;
    final subtitleFontSize = screenWidth * 0.09;
    final buttonHeight = screenHeight * 0.07;
    final buttonFontSize = screenWidth * 0.035;
    final horizontalPadding = screenWidth * 0.08;
    final bottomSpacing = screenHeight * 0.03;
    final indicatorWidth = screenWidth * 0.25;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image with dark overlay
          Image.network(
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800&q=80',
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.62),
            colorBlendMode: BlendMode.darken,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(color: const Color(0xFF111111));
            },
            errorBuilder: (_, __, ___) =>
                Container(color: const Color(0xFF111111)),
          ),

          // Gradient overlay — stronger at top & bottom
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xCC000000),
                  Colors.transparent,
                  Colors.transparent,
                  Color(0xEE000000),
                ],
                stops: [0.0, 0.25, 0.6, 1.0],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  SizedBox(height: topSpacing),

                  // Icon badge
                  SplashIcon(
                    iconSize: iconSize,
                    iconBorderWidth: iconBorderWidth,
                    fadeAnimation: _fadeIcon,
                  ),

                  SizedBox(height: screenHeight * 0.035),

                  // Welcome title
                  SplashTitle(
                    titleFontSize: titleFontSize,
                    subtitleFontSize: subtitleFontSize,
                    fadeAnimation: _fadeTitle,
                    slideAnimation: _slideTitle,
                  ),

                  const Spacer(),

                  // "EXPERIENCE FINE DINING"
                  FadeTransition(
                    opacity: _fadeSubtitle,
                    child: Text(
                      'EXPERIENCE FINE DINING',
                      style: GoogleFonts.montserrat(
                        fontSize: screenWidth * 0.028,
                        fontWeight: FontWeight.w400,
                        color: Colors.white60,
                        letterSpacing: 4.0,
                      ),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.035),

                  // GET STARTED button
                  SplashButton(
                    buttonHeight: buttonHeight,
                    buttonFontSize: buttonFontSize,
                    fadeAnimation: _fadeButton,
                    onPressed: _navigateToChat,
                  ),

                  SizedBox(height: screenHeight * 0.025),

                  // Bottom indicator line
                  SplashIndicator(
                    indicatorWidth: indicatorWidth,
                    fadeAnimation: _fadeButton,
                  ),

                  SizedBox(height: bottomSpacing),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
