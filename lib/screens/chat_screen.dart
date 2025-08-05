import 'package:flutter/material.dart';

import '../models/chat_conversation.dart';
import '../models/chat_message.dart';
import '../widgets/chat_list.dart';
import '../widgets/message_input.dart';

class ChatScreen extends StatefulWidget {
  final ChatConversation conversation;

  const ChatScreen({super.key, required this.conversation});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _showEmojiPicker = false;

  @override
  void initState() {
    super.initState();
    _loadSampleMessages();
  }

  void _loadSampleMessages() {
    // Thêm một số tin nhắn mẫu dựa trên conversation
    _messages.addAll([
      ChatMessage(
        text: 'Xin chào! Chào mừng bạn đến với cuộc trò chuyện!',
        isMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        reactions: {'👍': 2, '❤️': 1},
      ),
      ChatMessage(
        text: 'Cảm ơn! Tôi rất thích ứng dụng này.',
        isMe: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
        reactions: {'😊': 1},
      ),
      ChatMessage(
        text: 'Bạn có thể giúp tôi với vấn đề này không?',
        isMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      ),
    ]);
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add(
          ChatMessage(
            text: _messageController.text,
            isMe: true,
            timestamp: DateTime.now(),
            reactions: {},
          ),
        );
      });
      _messageController.clear();
      _scrollToBottom();
    }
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

  void _onEmojiSelected(String emoji) {
    setState(() {
      _messageController.text += emoji;
    });
  }

  void _toggleEmojiPicker() {
    setState(() {
      _showEmojiPicker = !_showEmojiPicker;
    });
  }

  void _addReaction(int messageIndex, String emoji) {
    setState(() {
      final message = _messages[messageIndex];
      final updatedReactions = Map<String, int>.from(message.reactions);
      updatedReactions[emoji] = (updatedReactions[emoji] ?? 0) + 1;

      _messages[messageIndex] = ChatMessage(
        text: message.text,
        isMe: message.isMe,
        timestamp: message.timestamp,
        reactions: updatedReactions,
      );
    });
  }

  void _removeReaction(int messageIndex, String emoji) {
    setState(() {
      final message = _messages[messageIndex];
      final updatedReactions = Map<String, int>.from(message.reactions);
      if (updatedReactions[emoji] != null) {
        updatedReactions[emoji] = updatedReactions[emoji]! - 1;
        if (updatedReactions[emoji]! <= 0) {
          updatedReactions.remove(emoji);
        }
      }

      _messages[messageIndex] = ChatMessage(
        text: message.text,
        isMe: message.isMe,
        timestamp: message.timestamp,
        reactions: updatedReactions,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            _buildAvatar(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.conversation.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  if (widget.conversation.isGroup)
                    const Text(
                      'Nhóm • 5 thành viên',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.video_call, color: Colors.white),
            onPressed: () {
              // TODO: Implement video call
            },
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white),
            onPressed: () {
              // TODO: Implement voice call
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              // TODO: Show more options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ChatList(
            messages: _messages,
            scrollController: _scrollController,
            onAddReaction: _addReaction,
            onRemoveReaction: _removeReaction,
          ),
          MessageInput(
            messageController: _messageController,
            showEmojiPicker: _showEmojiPicker,
            onSendMessage: _sendMessage,
            onToggleEmojiPicker: _toggleEmojiPicker,
            onEmojiSelected: _onEmojiSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (widget.conversation.name == 'Lẩu gà lá é MAY - 173 Hoàng Sa,...') {
      return Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.orange[300],
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Center(
          child: Text(
            'LẨU\nGÀ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (widget.conversation.name == 'Cấu trúc dữ liệu và giải thuật') {
      return Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.blue[300],
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Center(
          child: Text(
            'TRỊ\nTUỆ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      return CircleAvatar(
        radius: 18,
        backgroundColor: Colors.grey[700],
        backgroundImage: widget.conversation.avatarUrl != null
            ? NetworkImage(widget.conversation.avatarUrl!)
            : null,
        child: widget.conversation.avatarUrl == null
            ? Icon(
                widget.conversation.isGroup ? Icons.group : Icons.person,
                color: Colors.grey[400],
                size: 20,
              )
            : null,
      );
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
