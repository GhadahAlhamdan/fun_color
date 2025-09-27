import 'package:flutter/material.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';
import 'package:funcolor/screens/on_boarding_screen.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _retypePasswordController =
      TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _newPasswordController.dispose();
    _retypePasswordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// Show bottom sheet for success/error, auto-close in 2 seconds
  void _showBottomSheet(
    String message,
    bool isSuccess, {
    VoidCallback? onComplete,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isSuccess ? Colors.green : Colors.red,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: 120,
        child: Center(
          child: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pop();
        if (onComplete != null) onComplete();
      }
    });
  }

  void _changePassword(UserProfileController profile) {
    final newPass = _newPasswordController.text;
    final retypePass = _retypePasswordController.text;

    if (newPass.isEmpty || retypePass.isEmpty) {
      _showBottomSheet("Please fill all fields.", false);
      return;
    }

    if (newPass != retypePass) {
      _showBottomSheet("Passwords do not match.", false);
      return;
    }

    _showBottomSheet("Password changed successfully!", true);
    _newPasswordController.clear();
    _retypePasswordController.clear();
  }

  void _deleteAccount(UserProfileController profile) {
    final emailInput = _emailController.text.trim();

    if (emailInput != profile.email) {
      _showBottomSheet("Email does not match your account.", false);
      return;
    }

    _emailController.clear();

    _showBottomSheet(
      "Account deleted successfully!",
      true,
      onComplete: () {
        // Redirect to onboarding screen after success
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => OnboardingScreen()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<UserProfileController>(context);
    final theme = Theme.of(context);

    return Scaffold(
      endDrawer: ActivityDrawer(
        username: profile.username,
        childPhoto: profile.childPhoto,
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Text("Settings", style: theme.textTheme.displayMedium),
          flexibleSpace: Container(
            color: Colors.white,
            padding: const EdgeInsets.only(left: 16.0, top: 40),
            alignment: Alignment.centerLeft,
            child: Image.asset(
              'assets/images/logo.png',
              width: 120,
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0, top: 10),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: profile.childPhoto,
              ),
            ),
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.black),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            indicatorColor: Colors.purple,
            tabs: const [
              Tab(text: "Change Password"),
              Tab(text: "Delete Account"),
            ],
          ),
        ),
      ),
      body: Container(
        color: const Color(0xFFF1E3F4),
        padding: const EdgeInsets.all(16.0),
        child: TabBarView(
          controller: _tabController,
          children: [
            // Change Password Tab
            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  TextField(
                    controller: _newPasswordController,
                    obscureText: true,
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      labelText: "New Password",
                      labelStyle: theme.textTheme.bodyMedium,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _retypePasswordController,
                    obscureText: true,
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      labelText: "Retype Password",
                      labelStyle: theme.textTheme.bodyMedium,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () => _changePassword(profile),
                      child: Text(
                        "Next",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Delete Account Tab
            SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      labelText: "Confirm Email",
                      labelStyle: theme.textTheme.bodyMedium,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _deleteAccount(profile),
                        child: Text(
                          "DELETE",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _emailController.clear(),
                        child: Text(
                          "Cancel",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
