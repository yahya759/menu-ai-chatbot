import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/message_bubble.dart';
import '../widgets/date_divider.dart';
import '../widgets/typing_indicator.dart';
import '../widgets/chat_input.dart';

// ─── Chat Screen ──────────────────────────────────────────────────────────────
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<ChatCubit>().sendMessage(text);
    _controller.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive sizing
    final horizontalPadding = screenWidth * 0.04;
    final verticalPadding = screenHeight * 0.015;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F0EB),
      appBar: _buildAppBar(screenWidth),
      body: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          // Show SnackBar on error
          if (state is ChatError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
          _scrollToBottom();
        },
        builder: (context, state) {
          final messages = state.messages;
          final isLoading = state is ChatLoading;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  itemCount: messages.length + (isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == messages.length && isLoading) {
                      return TypingIndicator(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                      );
                    }
                    final m = messages[index];
                    if (index == 0) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DateDivider(label: 'TODAY', screenWidth: screenWidth),
                          SizedBox(height: screenHeight * 0.015),
                          MessageBubble(
                            message: m,
                            screenWidth: screenWidth,
                            screenHeight: screenHeight,
                          ),
                        ],
                      );
                    }
                    return MessageBubble(
                      message: m,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                    );
                  },
                ),
              ),
              ChatInput(
                controller: _controller,
                onSend: _sendMessage,
                screenWidth: screenWidth,
                screenHeight: screenHeight,
              ),
            ],
          );
        },
      ),
    );
  }

  // ─── AppBar ─────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(double screenWidth) {
    final avatarSize = screenWidth * 0.1;
    final avatarIconSize = screenWidth * 0.045;
    final appBarIconSize = screenWidth * 0.045;
    final appBarTitleFontSize = screenWidth * 0.032;
    final appBarSubtitleFontSize = screenWidth * 0.025;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      shadowColor: Colors.black12,
      leadingWidth: 40,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          size: appBarIconSize * 0.45,
          color: Colors.black87,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Stack(
            children: [
              Container(
                width: avatarSize,
                height: avatarSize,
                decoration: const BoxDecoration(
                  color: Color(0xFF1A1A1A),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.restaurant,
                  color: const Color(0xFFC8963E),
                  size: avatarIconSize,
                ),
              ),
              Positioned(
                bottom: 1,
                right: 1,
                child: Container(
                  width: avatarSize * 0.25,
                  height: avatarSize * 0.25,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: avatarSize * 0.25),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "L'AMBROISIE",
                style: TextStyle(
                  fontSize: appBarTitleFontSize,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                'CONCIERGE ONLINE',
                style: TextStyle(
                  fontSize: appBarSubtitleFontSize,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF4CAF50),
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black54),
          onPressed: () {},
        ),
      ],
    );
  }
}
