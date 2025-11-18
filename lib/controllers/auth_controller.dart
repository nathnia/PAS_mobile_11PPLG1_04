import 'dart:convert';

import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/login_model.dart';

class ClientNetwork {
  static const String baseUrl = 'https://mediadwi.com/api/';
}

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  void loginApi() async {
    isLoading.value = true;

    final url = Uri.parse('${ClientNetwork.baseUrl}latihan/login');
    try {
      final response = await http.post(
        url,
        body: {
          'username': usernameController.text.trim(),
          'password': passwordController.text.trim(),
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final loginResponse = LoginModel.fromJson(data);

        if (loginResponse.status == true) {
          Get.snackbar(
            "Success",
            loginResponse.message,
          );

          final prefs = await SharedPreferences.getInstance();
          prefs.setString("token", loginResponse.token);

          Get.offAllNamed(AppRoutes.mainMenu);
        } else {
          Get.snackbar(
            "Failed",
            loginResponse.message,
          );
        }
      } else {
        Get.snackbar(
          "Error",
          "Server error: ${response.statusCode}",
        );
      }
    } catch (e) {
      Get.snackbar(
        "Exception",
        "$e",
      );
    }

    isLoading.value = false;
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.splashscreen);
  }
}
