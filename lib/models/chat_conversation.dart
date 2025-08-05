class ChatConversation {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isGroup;
  final bool isMuted;
  final bool hasUnreadMessages;
  final String? avatarUrl;
  final String?
  lastActivity; // Ví dụ: "Phong đã gửi 1 ảnh", "Đã bày tỏ cảm xúc ❤️"

  ChatConversation({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    this.isGroup = false,
    this.isMuted = false,
    this.hasUnreadMessages = false,
    this.avatarUrl,
    this.lastActivity,
  });
}
