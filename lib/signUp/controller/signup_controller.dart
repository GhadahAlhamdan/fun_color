import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SignupController {
  // Controllers for textfields
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final retypePasswordController = TextEditingController();

  // Password visibility toggle
  bool obscurePassword = true;
  bool obscureRetypePassword = true;

  // Toggle functions
  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
  }

  void toggleObscureRetypePassword() {
    obscureRetypePassword = !obscureRetypePassword;
  }

  // Validators
  String? validateUsername() {
    if (usernameController.text.isEmpty) {
      return "username_is_required".tr();
    } else if (usernameController.text.length < 3) {
      return "Username must be at least 3 characters";
    }
    return null;
  }

  String? validateEmail() {
    if (emailController.text.isEmpty) {
      return "email_is_required".tr();
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(emailController.text)) {
      return "valid_email".tr();
    }
    return null;
  }

  String? validatePassword() {
    if (passwordController.text.isEmpty) {
      return "password_is_required".tr();
    } else if (passwordController.text.length < 6) {
      return "password_condition".tr();
    }
    return null;
  }

  String? validateRetypePassword() {
    if (retypePasswordController.text.isEmpty) {
      return "please_retype_password".tr();
    } else if (retypePasswordController.text != passwordController.text) {
      return "password_doesnt_match".tr();
    }
    return null;
  }

  // Check if all inputs are valid
  bool isValid() {
    return validateUsername() == null &&
        validateEmail() == null &&
        validatePassword() == null &&
        validateRetypePassword() == null;
  }

  // Dispose controllers
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    retypePasswordController.dispose();
  }
}
