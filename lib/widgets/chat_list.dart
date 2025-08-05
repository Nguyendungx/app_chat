import 'package:flutter/material.dart';

import '../models/chat_message.dart';
import 'message_bubble.dart';

class ChatList extends StatelessWidget {
  final List<ChatMessage> messages;
  final ScrollController scrollController;
  final Function(int, String) onAddReaction;
  final Function(int, String) onRemoveReaction;

  const ChatList({
    super.key,
    required this.messages,
    required this.scrollController,
    required this.onAddReaction,
    required this.onRemoveReaction,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: const Color(0xFF1C1C1E),
        child: ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            return MessageBubble(
              message: message,
              messageIndex: index,
              onAddReaction: onAddReaction,
              onRemoveReaction: onRemoveReaction,
            );
          },
        ),
      ),
    );
  }
}
