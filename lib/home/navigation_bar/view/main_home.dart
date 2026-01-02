import 'package:bosplan/home/navigation_bar/view/completeadmin_panel.dart';
import 'package:bosplan/authentication/register/controller/register_controller.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final HomepageController controller = HomepageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: CompleteAdminPanel()),
    );
  }
}
