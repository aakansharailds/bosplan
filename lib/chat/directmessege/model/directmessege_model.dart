class DirectMessage {
  final String id;
  final String name;
  final String lastMessage;
  final String avatarUrl;
  final bool isOnline;
  final String time;

  DirectMessage({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.avatarUrl,
    required this.isOnline,
    required this.time,
  });
}
