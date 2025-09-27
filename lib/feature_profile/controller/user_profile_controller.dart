import 'dart:io';
import 'package:flutter/material.dart';

class UserProfileController extends ChangeNotifier {
  String _username = "";
  String _email = "";
  int? _childAge;
  String? _photoPath;

  // Getters
  String get username => _username;
  String get email => _email;
  int? get childAge => _childAge;
  ImageProvider? get childPhoto =>
      _photoPath != null ? FileImage(File(_photoPath!)) : null;

  // Update individual fields
  void updateUsername(String newUsername) {
    _username = newUsername;
    notifyListeners();
  }

  void updateEmail(String newEmail) {
    _email = newEmail;
    notifyListeners();
  }

  void updatePhoto(File newPhoto) {
    _photoPath = newPhoto.path;
    notifyListeners();
  }

  void updateChildAge(int age) {
    _childAge = age;
    notifyListeners();
  }

  // Unified update method
  void updateUserProfile({
    String? username,
    File? childPhoto,
    int? childAge,
    String? email,
  }) {
    if (username != null) _username = username;
    if (childPhoto != null) _photoPath = childPhoto.path;
    if (childAge != null) _childAge = childAge;
    if (email != null) _email = email;
    notifyListeners();
  }

  // set user data
  void setUser({
    required String username,
    required String email,
    int? childAge,
    File? photo,
  }) {
    _username = username;
    _email = email;
    _childAge = childAge;
    if (photo != null) _photoPath = photo.path;
    notifyListeners();
  }
}
