import 'package:bosplan/chat/directmessege/model/directmessege_model.dart';
import 'package:flutter/material.dart';

class DirectMessageTile extends StatelessWidget {
  final DirectMessage dm;
  const DirectMessageTile({super.key, required this.dm});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),

      leading: Stack(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade200,
              image: DecorationImage(
                image: NetworkImage(dm.avatarUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),

          if (dm.isOnline)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                height: 12,
                width: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
        ],
      ),

      title: Text(dm.name, style: const TextStyle(fontWeight: FontWeight.w600)),

      subtitle: Text(
        dm.lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),

      trailing: Text(
        dm.time,
        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
      ),

      onTap: () {},
    );
  }
}
