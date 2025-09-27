import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:funcolor/appColor/app_color.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';
import 'package:funcolor/login/controller/login_controller_controller.dart';
import 'package:funcolor/login/screen/forget_password_screen.dart';
import 'package:funcolor/screens/navigation_bar_screen.dart';
import 'package:funcolor/signUp/screen/signup_screen.dart';
import 'package:funcolor/themeApp/widget/gradient_button.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final LoginController _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        children: [
          // Background layers
          Positioned.fill(
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/Login.png',
                  fit: BoxFit.cover,
                  width: size.width,
                  height: size.height,
                ),
                Image.asset(
                  'assets/images/Stars.png',
                  fit: BoxFit.cover,
                  width: size.width,
                  height: size.height,
                ),
                Image.asset(
                  'assets/images/Group 80.png',
                  fit: BoxFit.cover,
                  width: size.width,
                  height: size.height,
                ),

                Positioned(
                  top: 16,
                  right: 16,
                  child: DropdownButton<Locale>(
                    underline: const SizedBox(),
                    icon: const Icon(Icons.language, color: Colors.black),
                    items: const [
                      DropdownMenuItem(
                        value: Locale('en'),
                        child: Text('English'),
                      ),
                      DropdownMenuItem(
                        value: Locale('ar'),
                        child: Text('Arabic'),
                      ),
                    ],
                    onChanged: (Locale? locale) {
                      if (locale != null) {
                        context.setLocale(locale);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          // White container in center
          Center(
            child: Container(
              width: 600,
              height: 670,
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
                    // Logo at top-left
                    Image.asset('assets/images/logo.png', height: 60),
                    const SizedBox(height: 20),

                    // Username
                    TextFormField(
                      controller: _controller.usernameController,
                      decoration: InputDecoration(
                        labelText: 'username'.tr(),
                        labelStyle: textTheme.bodyLarge?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppColors.greyLight),
                        ),
                        filled: true,
                        fillColor: AppColors.textFieldBackground,
                        suffixIcon: Icon(
                          Icons.person,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      validator: (value) => _controller.validateUsername(),
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 15),

                    // Password
                    TextFormField(
                      controller: _controller.passwordController,
                      obscureText: _controller.obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'password'.tr(),
                        labelStyle: textTheme.bodyLarge?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppColors.greyLight),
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
                          onPressed: () =>
                              setState(() => _controller.toggleObscure()),
                        ),
                      ),
                      validator: (value) => _controller.validatePassword(),
                      style: textTheme.bodyLarge,
                    ),

                    // Forget Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ForgetPasswordScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'forget_password'.tr(),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Login button
                    SizedBox(
                      width: double.infinity,
                      child: GradientButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate() &&
                              _controller.isValid()) {
                            if (_controller.checkCredentials()) {
                              // Update provider with username
                              final userProfile =
                                  Provider.of<UserProfileController>(
                                    context,
                                    listen: false,
                                  );
                              userProfile.updateUserProfile(
                                username: _controller.usernameController.text,
                              );

                              // Navigate to NavigationBarScreen
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => NavigationBarScreen(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'invalid_email_or_password'.tr(),
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        },
                        child: Text(
                          'login'.tr(),
                          style: textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Signup prompt
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "dont_have_an_account".tr(),
                          style: textTheme.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SignupScreen()),
                          ),
                          child: Text(
                            'signup'.tr(),
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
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
