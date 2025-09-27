import 'dart:io';
import 'package:flutter/material.dart';
import 'package:funcolor/appColor/app_color.dart';
import 'package:funcolor/screens/navigation_bar_screen.dart';
import 'package:funcolor/themeApp/widget/gradient_button.dart';
import 'package:funcolor/signUp/controller/signup2_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';

class Signup2Screen extends StatefulWidget {
  final String username;
  final String email;

  const Signup2Screen({super.key, required this.username, required this.email});

  @override
  State<Signup2Screen> createState() => _Signup2ScreenState();
}

class _Signup2ScreenState extends State<Signup2Screen> {
  final _formKey = GlobalKey<FormState>();
  final Signup2Controller _controller = Signup2Controller();
  int? _selectedAge;

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _controller.setChildPhoto(File(pickedFile.path));
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final userProfile = Provider.of<UserProfileController>(
      context,
      listen: false,
    );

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
              ],
            ),
          ),

          // White container
          Center(
            child: Container(
              width: 600,
              height: 700,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Image.asset('assets/images/logo.png', height: 50),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Welcome, ${widget.username}!",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Age selection + photo
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Age selection
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Select Child Age",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 10,
                                children: [2, 3, 4, 5].map((age) {
                                  return ChoiceChip(
                                    label: Text(age.toString()),
                                    selected: _selectedAge == age,
                                    selectedColor: AppColors.primary,
                                    labelStyle: TextStyle(
                                      color: _selectedAge == age
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                    ),
                                    onSelected: (_) {
                                      setState(() {
                                        _selectedAge = age;
                                        _controller.ageController.text = age
                                            .toString();
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 50),
                              const Text(
                                "Child Photo",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () =>
                                        _pickImage(ImageSource.gallery),
                                    icon: const Icon(Icons.photo_library),
                                    label: const Text("Gallery"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.secondary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  ElevatedButton.icon(
                                    onPressed: () =>
                                        _pickImage(ImageSource.camera),
                                    icon: const Icon(Icons.camera_alt),
                                    label: const Text("Camera"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.secondary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),

                        // Photo preview
                        Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(46),
                            color: AppColors.greyLight,
                            image: _controller.childPhoto != null
                                ? DecorationImage(
                                    image: FileImage(_controller.childPhoto!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: _controller.childPhoto == null
                              ? const Icon(
                                  Icons.add_a_photo,
                                  size: 40,
                                  color: AppColors.textSecondary,
                                )
                              : null,
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Let's Start button
                    SizedBox(
                      width: double.infinity,
                      child: GradientButton(
                        onPressed: () {
                          if (_selectedAge != null &&
                              _controller.childPhoto != null) {
                            //  Update provider first
                            userProfile.updateUserProfile(
                              username: widget.username,
                              email: widget.email,
                              childAge: _selectedAge!,
                              childPhoto: _controller.childPhoto!,
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => NavigationBarScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please select age and photo"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Let's Start",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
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
