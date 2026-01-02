import 'package:bosplan/chat/groupchat/model/groupchat_model.dart';
import 'package:bosplan/chat/groupchat/view/demogroup_chat.dart';
import 'package:bosplan/chat/groupchat/view/groupchat_tile.dart';
import 'package:flutter/material.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6F8),

      body: ListView.separated(
        itemCount: demoGroups.length,
        separatorBuilder: (_, __) =>
            Divider(height: 1, color: Colors.grey.shade300),
        itemBuilder: (context, index) {
          final GroupModel group = demoGroups[index];
          return GroupTile(group: group);
        },
      ),

      /// CREATE GROUP BUTTON
      floatingActionButton: FloatingActionButton(
        heroTag: 'create_group_fab',
        backgroundColor: const Color(0xff6BCF63),
        onPressed: () {
          // TODO: Create group
        },
        child: const Icon(Icons.group_add, size: 26),
      ),
    );
  }
}
