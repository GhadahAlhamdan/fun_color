import 'package:flutter/material.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:funcolor/widget/menu_drawer.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      final profile = Provider.of<UserProfileController>(
        context,
        listen: false,
      );
      profile.updatePhoto(File(pickedFile.path));
    }
  }

  void _editField(
    String fieldName,
    String currentValue,
    Function(String) onSave,
  ) {
    final controller = TextEditingController(text: currentValue);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit $fieldName"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: fieldName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _changeAge(UserProfileController profile) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Select Child Age"),
        content: Wrap(
          spacing: 10,
          children: [2, 3, 4, 5].map((age) {
            return ChoiceChip(
              label: Text(age.toString()),
              selected: profile.childAge == age,
              selectedColor: Colors.purple,
              onSelected: (_) {
                profile.updateChildAge(age);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<UserProfileController>(context);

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
          title: const Text(
            "Profile",
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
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
            if (profile.childPhoto != null)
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
        ),
      ),
      body: Container(
        color: const Color(0xFFF1E3F4),
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // left side actions
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo),
                  label: const Text("Change Photo (Gallery)"),
                ),
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Change Photo (Camera)"),
                ),
                ElevatedButton.icon(
                  onPressed: () => _editField(
                    "Username",
                    profile.username,
                    (val) => profile.updateUsername(val),
                  ),
                  icon: const Icon(Icons.person),
                  label: const Text("Edit Username"),
                ),
                ElevatedButton.icon(
                  onPressed: () => _editField(
                    "Email",
                    profile.email,
                    (val) => profile.updateEmail(val),
                  ),
                  icon: const Icon(Icons.email),
                  label: const Text("Edit Email"),
                ),
                ElevatedButton.icon(
                  onPressed: () => _changeAge(profile),
                  icon: const Icon(Icons.cake),
                  label: const Text("Change Age"),
                ),
              ],
            ),

            // right side user info
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 50, backgroundImage: profile.childPhoto),
                const SizedBox(height: 12),
                Text(
                  profile.username,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  profile.email.isNotEmpty ? profile.email : "No Email",
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 8),
                Text(
                  profile.childAge != null
                      ? "Age: ${profile.childAge}"
                      : "Age not set",
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
