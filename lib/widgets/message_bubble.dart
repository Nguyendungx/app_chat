import 'package:flutter/material.dart';

import '../models/chat_message.dart';
import 'message_actions.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final int messageIndex;
  final Function(int, String) onAddReaction;
  final Function(int, String) onRemoveReaction;

  const MessageBubble({
    super.key,
    required this.message,
    required this.messageIndex,
    required this.onAddReaction,
    required this.onRemoveReaction,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.85,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!message.isMe) ...[
              // Message bubble for other person's messages (left side)
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMessageContainer(context),
                    if (message.reactions.isNotEmpty)
                      _buildReactionsContainer(),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Action buttons
              MessageActions(
                message: message,
                messageIndex: messageIndex,
                onAddReaction: onAddReaction,
                onRemoveReaction: onRemoveReaction,
              ),
            ] else ...[
              // Action buttons for my messages (right side)
              MessageActions(
                message: message,
                messageIndex: messageIndex,
                onAddReaction: onAddReaction,
                onRemoveReaction: onRemoveReaction,
              ),
              const SizedBox(width: 8),
              // Message bubble for my messages
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildMessageContainer(context),
                    if (message.reactions.isNotEmpty)
                      _buildReactionsContainer(),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContainer(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: message.isMe ? Colors.blue : const Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.text,
            style: TextStyle(
              color: message.isMe ? Colors.white : Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatTime(message.timestamp),
            style: TextStyle(
              color: message.isMe
                  ? Colors.white.withOpacity(0.7)
                  : Colors.grey[400],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReactionsContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: Wrap(
        spacing: 4,
        children: message.reactions.entries.map((entry) {
          return GestureDetector(
            onTap: () => onRemoveReaction(messageIndex, entry.key),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Text(
                '${entry.key}${entry.value > 1 ? entry.value : ''}',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}
