import 'package:flutter/material.dart';

import '../models/chat_conversation.dart';
import '../widgets/chat_list_item.dart';
import 'chat_screen.dart';

class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({super.key});

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> {
  final List<ChatConversation> _conversations = [];
  final String _selectedTab = 'Tất cả';

  @override
  void initState() {
    super.initState();
    _loadSampleConversations();
  }

  void _loadSampleConversations() {
    _conversations.addAll([
      ChatConversation(
        id: '1',
        name: 'Lẩu gà lá é MAY - 173 Hoàng Sa,...',
        lastMessage: 'Cảm ơn bạn đã đặt hàng!',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
        hasUnreadMessages: true,
        lastActivity: '2 tin nhắn mới',
      ),
      ChatConversation(
        id: '2',
        name: 'Khang Thinh Nguyen',
        lastMessage: 'Làm giúp t cái khảo sát này nha.',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
      ),
      ChatConversation(
        id: '3',
        name: 'Nguyễn Ngân',
        lastMessage: 'Tôi sẽ gửi file cho bạn',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
        hasUnreadMessages: true,
        lastActivity: 'Đã bày tỏ cảm xúc ❤️',
      ),
      ChatConversation(
        id: '4',
        name: 'Nguyễn Hữu Đại',
        lastMessage: 'Cuộc gọi nhỡ',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 3)),
        lastActivity: 'Trả lời?',
      ),
      ChatConversation(
        id: '5',
        name: 'Cấu trúc dữ liệu và giải thuật',
        lastMessage: 'Có ai biết cách implement thuật toán này không?',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 4)),
        isGroup: true,
        lastActivity: 'Đoạn chat chung: 11',
      ),
      ChatConversation(
        id: '6',
        name: 'Prep TOEIC Vie...',
        lastMessage: 'Inbox nhận ưu đãi 20% học p...',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 5)),
        lastActivity: 'Xem thêm',
      ),
      ChatConversation(
        id: '7',
        name: 'Sắp tốt nghiệp',
        lastMessage: 'Ghiền lẩu bò: Dắt',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 7)),
        isGroup: true,
        lastActivity: 'Hỏi Meta AI',
      ),
    ]);
  }

  List<ChatConversation> get _filteredConversations {
    switch (_selectedTab) {
      case 'Chưa đọc':
        return _conversations.where((conv) => conv.hasUnreadMessages).toList();
      case 'Nhóm':
        return _conversations.where((conv) => conv.isGroup).toList();
      default:
        return _conversations;
    }
  }

  void _onConversationTap(ChatConversation conversation) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(conversation: conversation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E), // Dark background
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1E),
        elevation: 0,
        title: const Text(
          'messenger',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 20),
            ),
            onPressed: () {
              // TODO: Implement new message
            },
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue[600],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'f',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // Search bar with Meta AI
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Hỏi Meta AI hoặc tìm kiếm',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),

          // Stories section
          Container(
            height: 80,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildStoryItem('Thịnh', null),
                _buildStoryItem('Trần', null),
                _buildStoryItem('', null),
                _buildStoryItem('', null),
                _buildStoryItem('', null),
              ],
            ),
          ),

          // Conversations list
          Expanded(
            child: ListView.builder(
              itemCount: _filteredConversations.length,
              itemBuilder: (context, index) {
                final conversation = _filteredConversations[index];
                return ChatListItem(
                  conversation: conversation,
                  onTap: () => _onConversationTap(conversation),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFF2C2C2E),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNavItem(Icons.chat_bubble, 'Đoạn chat', true),
            _buildBottomNavItem(Icons.auto_stories, 'Tin', false),
            _buildBottomNavItem(Icons.menu, 'Menu', false),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryItem(String name, String? imageUrl) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[700],
            backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
            child: imageUrl == null
                ? Icon(Icons.person, color: Colors.grey[400], size: 30)
                : null,
          ),
          if (name.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.blue : Colors.grey[400], size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.blue : Colors.grey[400],
            fontSize: 12,
          ),
        ),
        if (isActive) ...[
          const SizedBox(height: 4),
          Container(
            width: 4,
            height: 4,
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
