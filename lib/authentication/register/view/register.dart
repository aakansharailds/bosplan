import 'package:bosplan/home/navigation_bar/view/main_home.dart';
import 'package:bosplan/authentication/login/view/login.dart';
import 'package:bosplan/authentication/register/controller/register_controller.dart';
import 'package:bosplan/utils/textinput.dart';
import 'package:bosplan/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class RegisterationScreen extends StatelessWidget {
  RegisterationScreen({super.key});
  final HomepageController controller = HomepageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: ListView(
            children: [
              SizedBox(height: 40),
              const Text(
                'Registration',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 6),

              const Text(
                'Enter details to continue',
                style: TextStyle(fontSize: 14, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              MinimalInput(
                label: 'Organisation Name',
                controller: controller.orgController,
              ),
              const SizedBox(height: 22),

              MinimalInput(
                label: 'Employee size',
                controller: controller.employeeSizeController,
              ),
              const SizedBox(height: 22),

              MinimalInput(
                label: 'Full name',
                controller: controller.fullNameController,
              ),
              const SizedBox(height: 22),

              MinimalInput(
                label: 'Email address',
                controller: controller.emailController,
              ),
              const SizedBox(height: 22),

              MinimalInput(
                label: 'Password',
                obscure: true,
                controller: controller.passwordController,
              ),
              const SizedBox(height: 22),

              MinimalInput(
                label: 'Phone',
                controller: controller.phoneController,
              ),
              const SizedBox(height: 32),

              MinimalInput(
                label: 'Job role',
                controller: controller.jobRoleController,
              ),
              const SizedBox(height: 32),

              /// Login Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HomePage()),
                    );
                  },
                  child: const Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.scaffoldBg,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              InkWell(
                onTap: () {
                  Get.to(LoginScreen());
                },
                child: Center(
                  child: Text(
                    'Already have an account? Login',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
