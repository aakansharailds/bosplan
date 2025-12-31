import 'package:bosplan/authentication/register/model/model_register.dart';
import 'package:flutter/material.dart';

class RegisterController {
  final orgController = TextEditingController();
  final employeeSizeController = TextEditingController();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final jobRoleController = TextEditingController();

  var RegisterApi;

  Future<void> register(BuildContext context) async {
    try {
      final request = RegisterRequest(
        organisationName: orgController.text.trim(),
        employeesize: employeeSizeController.text.trim(),
        fullname: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        phone: phoneController.text.trim(),
        jobRole: jobRoleController.text.trim(),
      );

      await RegisterApi.register(request);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Registration successful")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  void dispose() {
    orgController.dispose();
    employeeSizeController.dispose();
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    jobRoleController.dispose();
  }
}
