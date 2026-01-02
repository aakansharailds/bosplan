import 'package:bosplan/chat/chats/view/messege_screen.dart';
import 'package:bosplan/constants/app_colors.dart';
import 'package:flutter/material.dart';

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(color: AppColors.scaffoldBg, child: MessagesPage());
  }
}
