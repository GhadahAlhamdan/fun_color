import 'dart:io';
import 'package:flutter/material.dart';

class Signup2Controller {
  final TextEditingController ageController = TextEditingController();
  File? childPhoto;

  // Set selected photo
  void setChildPhoto(File photo) {
    childPhoto = photo;
  }

  // Check if photo are valid
  bool isValid() {
    return childPhoto != null;
  }

  void dispose() {
    ageController.dispose();
  }
}
