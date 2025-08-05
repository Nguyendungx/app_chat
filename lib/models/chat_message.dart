class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime timestamp;
  final Map<String, int> reactions; // emoji -> count

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.timestamp,
    Map<String, int>? reactions,
  }) : reactions = reactions ?? {};
}
