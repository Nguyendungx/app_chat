import 'package:flutter/material.dart';

import '../models/chat_message.dart';

class MessageActions extends StatelessWidget {
  final ChatMessage message;
  final int messageIndex;
  final Function(int, String) onAddReaction;
  final Function(int, String) onRemoveReaction;

  const MessageActions({
    super.key,
    required this.message,
    required this.messageIndex,
    required this.onAddReaction,
    required this.onRemoveReaction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () => _showReactionPicker(context),
          icon: Icon(
            Icons.emoji_emotions_outlined,
            color: Colors.grey[400],
            size: 20,
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
        ),
        IconButton(
          onPressed: () => _showReplyDialog(context),
          icon: Icon(Icons.reply, color: Colors.grey[400], size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
        ),
        IconButton(
          onPressed: () => _showMoreOptions(context),
          icon: Icon(Icons.more_vert, color: Colors.grey[400], size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
        ),
      ],
    );
  }

  void _showReactionPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2C2C2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        height: 200,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Chọn cảm xúc',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 6,
                children:
                    [
                      '👍',
                      '❤️',
                      '😊',
                      '😂',
                      '😮',
                      '😢',
                      '😡',
                      '👏',
                      '🙏',
                      '🎉',
                      '🔥',
                      '💯',
                    ].map((emoji) {
                      return GestureDetector(
                        onTap: () {
                          onAddReaction(messageIndex, emoji);
                          Navigator.pop(context);
                        },
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1C1C1E),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey[700]!),
                          ),
                          child: Center(
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showReplyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2C2C2E),
        title: const Text(
          'Trả lời tin nhắn',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Bạn muốn trả lời tin nhắn: "${message.text}"',
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tính năng trả lời sẽ được thêm sau!'),
                ),
              );
            },
            child: const Text('Trả lời', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2C2C2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.copy, color: Colors.white),
              title: const Text(
                'Sao chép',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đã sao chép tin nhắn!')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.forward, color: Colors.white),
              title: const Text(
                'Chuyển tiếp',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Tính năng chuyển tiếp sẽ được thêm sau!'),
                  ),
                );
              },
            ),
            if (message.isMe)
              ListTile(
                leading: const Icon(Icons.edit, color: Colors.white),
                title: const Text(
                  'Chỉnh sửa',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Tính năng chỉnh sửa sẽ được thêm sau!'),
                    ),
                  );
                },
              ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Xóa', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Tính năng xóa sẽ được thêm sau!'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
