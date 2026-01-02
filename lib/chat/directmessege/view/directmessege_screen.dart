import 'package:bosplan/chat/directmessege/model/directmessege_model.dart';
import 'package:bosplan/chat/directmessege/view/directmessege_tile.dart';
import 'package:flutter/material.dart';

class DirectMessagesPage extends StatelessWidget {
  DirectMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(top: 12),
      itemCount: demoDMs.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final dm = demoDMs[index];
        return DirectMessageTile(dm: dm);
      },
    );
  }

  final List<DirectMessage> demoDMs = [
    DirectMessage(
      id: '1',
      name: 'Rahul Sharma',
      lastMessage: 'Can you check this?',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
      isOnline: true,
      time: '2m',
    ),
    DirectMessage(
      id: '2',
      name: 'Ananya Gupta',
      lastMessage: 'Meeting at 5 PM',
      avatarUrl: 'https://i.pravatar.cc/150?img=32',
      isOnline: false,
      time: '10m',
    ),
    DirectMessage(
      id: '3',
      name: 'Vikram Singh',
      lastMessage: 'Sent the documents',
      avatarUrl: 'https://i.pravatar.cc/150?img=18',
      isOnline: true,
      time: '1h',
    ),
  ];
}
