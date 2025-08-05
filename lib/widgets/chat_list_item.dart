import 'package:flutter/material.dart';

import '../models/chat_conversation.dart';

class ChatListItem extends StatelessWidget {
  final ChatConversation conversation;
  final VoidCallback onTap;

  const ChatListItem({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: _buildAvatar(),
      title: Row(
        children: [
          Expanded(
            child: Text(
              conversation.name,
              style: TextStyle(
                fontWeight: conversation.hasUnreadMessages
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: 16,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (conversation.isMuted)
            Icon(Icons.volume_off, size: 16, color: Colors.grey[400]),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (conversation.lastActivity != null) ...[
            Row(
              children: [
                if (conversation.name == 'Nguyễn Hữu Đại') ...[
                  Text(
                    'Cuộc gọi nhỡ',
                    style: TextStyle(color: Colors.red[400], fontSize: 13),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    conversation.lastActivity!,
                    style: TextStyle(color: Colors.grey[400], fontSize: 13),
                  ),
                ] else if (conversation.name == 'Prep TOEIC Vie...') ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Quảng cáo',
                      style: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    conversation.lastActivity!,
                    style: const TextStyle(color: Colors.blue, fontSize: 13),
                  ),
                ] else if (conversation.name == 'Sắp tốt nghiệp') ...[
                  Text(
                    conversation.lastActivity!,
                    style: const TextStyle(color: Colors.blue, fontSize: 13),
                  ),
                ] else ...[
                  Text(
                    conversation.lastActivity!,
                    style: TextStyle(color: Colors.grey[400], fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ] else ...[
            Text(
              conversation.lastMessage,
              style: TextStyle(
                color: conversation.hasUnreadMessages
                    ? Colors.white
                    : Colors.grey[400],
                fontWeight: conversation.hasUnreadMessages
                    ? FontWeight.w500
                    : FontWeight.normal,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
      trailing: _buildTrailing(),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.grey[700],
          backgroundImage: conversation.avatarUrl != null
              ? NetworkImage(conversation.avatarUrl!)
              : null,
          child: conversation.avatarUrl == null ? _buildDefaultAvatar() : null,
        ),
        if (conversation.name == 'Prep TOEIC Vie...')
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDefaultAvatar() {
    if (conversation.name == 'Lẩu gà lá é MAY - 173 Hoàng Sa,...') {
      return Container(
        decoration: BoxDecoration(
          color: Colors.orange[300],
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Center(
          child: Text(
            'LẨU\nGÀ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (conversation.name == 'Cấu trúc dữ liệu và giải thuật') {
      return Container(
        decoration: BoxDecoration(
          color: Colors.blue[300],
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Center(
          child: Text(
            'TRỊ\nTUỆ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (conversation.name == 'Prep TOEIC Vie...') {
      return Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.blue, Colors.orange]),
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Center(
          child: Text(
            'P',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    } else {
      return Icon(
        conversation.isGroup ? Icons.group : Icons.person,
        color: Colors.grey[400],
        size: 30,
      );
    }
  }

  Widget _buildTrailing() {
    if (conversation.name == 'Nguyễn Hữu Đại') {
      return IconButton(
        icon: Icon(Icons.phone, color: Colors.grey[400]),
        onPressed: () {
          // TODO: Handle call
        },
      );
    } else if (conversation.name == 'Prep TOEIC Vie...') {
      return Container(
        width: 60,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.blue[600],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            'NHẬN\nNGAY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (conversation.name == 'Sắp tốt nghiệp') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 12,
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              'Hỏi Meta AI',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            _formatTime(conversation.lastMessageTime),
            style: TextStyle(
              color: conversation.hasUnreadMessages
                  ? Colors.blue
                  : Colors.grey[400],
              fontSize: 12,
              fontWeight: conversation.hasUnreadMessages
                  ? FontWeight.w500
                  : FontWeight.normal,
            ),
          ),
          if (conversation.hasUnreadMessages) ...[
            const SizedBox(height: 4),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      );
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      if (difference.inDays >= 7) {
        final weeks = (difference.inDays / 7).floor();
        return '$weeks tuần';
      }
      return 'Th ${difference.inDays}';
    } else if (difference.inHours > 0) {
      return 'Th ${difference.inHours}';
    } else if (difference.inMinutes > 0) {
      return 'Th ${difference.inMinutes}';
    } else {
      return 'Vừa xong';
    }
  }
}
