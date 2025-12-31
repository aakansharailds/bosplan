import 'dart:convert';
import 'package:bosplan/authentication/register/model/model_register.dart';
import 'package:bosplan/authentication/utils/api_client.dart';

class RegisterApi {
  static Future<void> register(RegisterRequest request) async {
    final response = await ApiClient.post("auth/register", request.toJson());

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      // handle success if needed
      print("Registration success: $data");
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Registration failed');
    }
  }
}
