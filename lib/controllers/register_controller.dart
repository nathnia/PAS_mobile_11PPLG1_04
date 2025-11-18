import 'dart:convert';

import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/models/register_model.dart';
import 'package:pas_mobile_11pplg1_04/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ClientNetwork {
  static const String baseUrl = 'https://mediadwi.com/api/';
}

class RegisterController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullnameController = TextEditingController();
  final emailController = TextEditingController();
  final isLoading = false.obs;

  void register() async {
    isLoading.value = true;

    final url = Uri.parse('${ClientNetwork.baseUrl}latihan/register-user');
    try {
      final response = await http.post(
        url,
        body: {
          'username': usernameController.text.trim(),
          'password': passwordController.text.trim(),
          'full_name': fullnameController.text.trim(),
          'email': emailController.text.trim(),
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final registerResponse = RegisterModel.fromJson(data);

        if (registerResponse.status == true) {
          Get.snackbar(
            "Success",
            registerResponse.message,
          );

          Get.offAllNamed(AppRoutes.login);
        } else {
          Get.snackbar(
            "Failed",
            registerResponse.message,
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
    fullnameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
