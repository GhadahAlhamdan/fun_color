import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:funcolor/login/screen/login_screen.dart';
import 'package:funcolor/signUp/controller/signup_controller.dart';
import 'package:funcolor/signUp/screen/signup2_screen.dart';
import 'package:funcolor/themeApp/widget/gradient_button.dart';
import 'package:funcolor/appColor/app_color.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final SignupController _controller = SignupController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background layers
          Positioned.fill(
            child: Stack(
              children: [
                Image.asset('assets/images/Login.png', fit: BoxFit.cover),
                Image.asset('assets/images/Stars.png', fit: BoxFit.cover),
                Image.asset('assets/images/Group 80.png', fit: BoxFit.cover),
              ],
            ),
          ),

          // Top-right language selector
          Positioned(
            top: 40,
            right: 20,
            child: PopupMenuButton<Locale>(
              icon: const Icon(Icons.language, color: Colors.black, size: 30),
              onSelected: (Locale locale) {
                context.setLocale(locale);
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<Locale>>[
                const PopupMenuItem(
                  value: Locale('en'),
                  child: Text('English'),
                ),
                const PopupMenuItem(value: Locale('ar'), child: Text('Arabic')),
              ],
            ),
          ),

          // White container in center
          Center(
            child: Container(
              width: 600,
              height: 750,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/logo.png', height: 60),
                    const SizedBox(height: 20),

                    // Username
                    TextFormField(
                      controller: _controller.usernameController,
                      decoration: InputDecoration(
                        labelText: 'username'.tr(),
                        labelStyle: const TextStyle(
                          color: AppColors.textPrimary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.greyLight,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.textFieldBackground,
                        suffixIcon: const Icon(
                          Icons.person,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      validator: (value) => _controller.validateUsername(),
                    ),
                    const SizedBox(height: 15),

                    // Email
                    TextFormField(
                      controller: _controller.emailController,
                      decoration: InputDecoration(
                        labelText: 'email'.tr(),
                        labelStyle: const TextStyle(
                          color: AppColors.textPrimary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.greyLight,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.textFieldBackground,
                        suffixIcon: const Icon(
                          Icons.email,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      validator: (value) => _controller.validateEmail(),
                    ),
                    const SizedBox(height: 15),

                    // Password
                    TextFormField(
                      controller: _controller.passwordController,
                      obscureText: _controller.obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'password'.tr(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.greyLight,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.textFieldBackground,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _controller.obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            setState(() {
                              _controller.toggleObscurePassword();
                            });
                          },
                        ),
                      ),
                      validator: (value) => _controller.validatePassword(),
                    ),
                    const SizedBox(height: 15),

                    // Retype Password
                    TextFormField(
                      controller: _controller.retypePasswordController,
                      obscureText: _controller.obscureRetypePassword,
                      decoration: InputDecoration(
                        labelText: 'retype_password'.tr(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.greyLight,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.textFieldBackground,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _controller.obscureRetypePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            setState(() {
                              _controller.toggleObscureRetypePassword();
                            });
                          },
                        ),
                      ),
                      validator: (value) =>
                          _controller.validateRetypePassword(),
                    ),
                    const SizedBox(height: 25),

                    // Next button
                    SizedBox(
                      width: double.infinity,
                      child: GradientButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => Signup2Screen(
                                  username: _controller.usernameController.text
                                      .trim(),
                                  email: _controller.emailController.text
                                      .trim(),
                                ),
                              ),
                            );
                          }
                        },
                        child: Text(
                          'next'.tr(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Already have account
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('already_have_account'.tr()),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            );
                          },
                          child: Text(
                            'login'.tr(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
