import 'package:bosplan/chat/chats/model/chat_messege_model.dart';
import 'package:bosplan/chat/chats/view/chattile.dart';
import 'package:bosplan/chat/messegeinputbar/view/messegeinput_screen.dart';
import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6F8),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final chat = demoChats[index];
              return ChatTile(chat: chat);
            }, childCount: demoChats.length),
          ),
        ],
      ),

      /// FLOATING BUTTON
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        elevation: 2,
        backgroundColor: const Color(0xff6BCF63),
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white, size: 40),
      ),

      bottomNavigationBar: MessageInputBar(
        onSend: (messege) {
          print('Message sent: $messege');
        },
      ),
    );
  }
}
