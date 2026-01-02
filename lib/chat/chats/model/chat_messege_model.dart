class ChatItem {
  final String name;
  final String lastMessage;
  final String image;
  final bool isOnline;

  ChatItem({
    required this.name,
    required this.lastMessage,
    required this.image,
    this.isOnline = false,
  });
}

final demoChats = [
  ChatItem(
    name: 'Marketing Team',
    lastMessage: 'You: Sent a file.',
    image: 'https://i.pravatar.cc/150?img=1',
    isOnline: true,
  ),
  ChatItem(
    name: 'Product Team',
    lastMessage: 'Emma: Meeting confirmed.',
    image: 'https://i.pravatar.cc/150?img=2',
  ),
  ChatItem(
    name: 'HR Team',
    lastMessage: 'Liam: Uploaded a document.',
    image: 'https://i.pravatar.cc/150?img=3',
    isOnline: true,
  ),
];
