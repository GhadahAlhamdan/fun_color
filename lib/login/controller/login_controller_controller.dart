import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LoginController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  // Simulated fixed credentials
  final String _storedUsername = 'Ghadah';
  final String _storedPassword = 'password123';

  String? validateUsername() {
    if (usernameController.text.isEmpty) return 'username_is_required'.tr();
    return null;
  }

  String? validatePassword() {
    if (passwordController.text.isEmpty) return 'password_is_required'.tr();
    if (passwordController.text.length < 6) return 'password_condition'.tr();
    return null;
  }

  bool isValid() {
    return validateUsername() == null && validatePassword() == null;
  }

  // Check if input matches stored credentials
  bool checkCredentials() {
    return usernameController.text == _storedUsername &&
        passwordController.text == _storedPassword;
  }

  void toggleObscure() {
    obscurePassword = !obscurePassword;
  }

  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
  }
}
