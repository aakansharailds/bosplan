import 'package:bosplan/chat/chats/model/chat_messege_model.dart';
import 'package:flutter/material.dart';

class ChatTile extends StatelessWidget {
  final ChatItem chat;
  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade200,
              image: DecorationImage(
                image: NetworkImage(chat.image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          if (chat.isOnline)
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                height: 18,
                width: 18,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1),
                ),
              ),
            ),
        ],
      ),

      title: Text(
        chat.name,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),

      subtitle: Text(
        chat.lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),

      trailing: const Icon(Icons.chevron_right),
    );
  }
}
