import 'package:bosplan/authentication/forgetpassword/controller/forgetpassword_controller.dart';
import 'package:bosplan/authentication/utils/textinput.dart';
import 'package:bosplan/constants/app_colors.dart';
import 'package:bosplan/authentication/register/view/register.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
  final ForgetPasswordController controller = ForgetPasswordController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(),

              const Text(
                'Forget Passsword',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 6),

              // const Text(
              //   'Enter your credentials to continue',
              //   style: TextStyle(fontSize: 14, color: Colors.black54),
              //   textAlign: TextAlign.center,
              // ),
              const SizedBox(height: 40),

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
              const SizedBox(height: 32),

              MinimalInput(
                label: 'Change Password',
                obscure: true,
                controller: controller.changePasswordController,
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
                  onPressed: () {},
                  child: const Text(
                    'Change Password',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.scaffoldBg,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // TextButton(
              //   onPressed: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (_) => RegisterationScreen()),
              //     );
              //   },
              //   style: TextButton.styleFrom(foregroundColor: Colors.black87),
              //   child: const Text(
              //     'Forgot password?',
              //     style: TextStyle(fontSize: 13),
              //   ),
              // ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
