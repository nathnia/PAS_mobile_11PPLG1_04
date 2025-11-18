import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg1_04/widgets/widget_button.dart';
import 'package:pas_mobile_11pplg1_04/widgets/widget_textfield.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Color.fromRGBO(243, 243, 250, 1),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                    color: Colors.black.withAlpha(05),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 70,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "Login",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Welcome back! Please enter your credentials.",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 32),

                  CustomTextField(
                    labelText: "Username",
                    textEditingController: controller.usernameController,
                    prefixIcon: Icons.person,
                  ),

                  const SizedBox(height: 20),

                  CustomTextField(
                    labelText: "Password",
                    textEditingController: controller.passwordController,
                    isPassword: true,
                    prefixIcon: Icons.lock,
                  ),

                  const SizedBox(height: 28),

                  Obx(
                    () => SizedBox(
                      height: 50,
                      child: controller.isLoading.value
                          ? const Center(
                              child: SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 5,
                                  color: Color.fromRGBO(68, 94, 145, 1),
                                ),
                              ),
                            )
                          : CustomButton(
                              text: "Login",
                              onPressed: controller.loginApi,
                            ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
