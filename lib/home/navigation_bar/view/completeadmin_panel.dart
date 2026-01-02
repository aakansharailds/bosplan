import 'package:bosplan/home/navigation_bar/controller/bottomnavcontroller.dart';
import 'package:bosplan/home/navigation_bar/controller/mydrawercontroller.dart';
import 'package:bosplan/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../util/pages.dart';

class CompleteAdminPanel extends StatelessWidget {
  CompleteAdminPanel({super.key});

  final controller = Get.put(MyDrawerController());
  final BottomNavController navController = Get.put(BottomNavController());

  final titles = ['Home', 'Direct Messages', 'Groups', 'Tasks'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.primary,
          elevation: 0,
          clipBehavior: Clip.none,

          title: const SizedBox.shrink(),

          flexibleSpace: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      titles[navController.currentPage.value],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Search messeges, links, files...',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                                fillColor: Colors.transparent,
                                border: InputBorder.none,
                              ),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),

                          Icon(Icons.search, color: AppColors.accent),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

      body: Obx(
        () => IndexedStack(
          index: navController.currentPage.value,
          children: pages,
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Obx(
          () => BottomNavigationBar(
            currentIndex: navController.currentPage.value,
            onTap: navController.changePage,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.message),
                label: 'DMs',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.groups_2),
                label: 'Groups',
              ),
              BottomNavigationBarItem(icon: Icon(Iconsax.task), label: 'Tasks'),
            ],
          ),
        ),
      ),
    );
  }
}
