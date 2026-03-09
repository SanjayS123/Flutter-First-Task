//import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CategoryImageProvider extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  XFile? selectedImage;
  Uint8List? webImage;

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image != null) {
      if (kIsWeb) {
        webImage = await image.readAsBytes();
      } else {
        webImage = null;
      }

      selectedImage = image;
      notifyListeners();
    }
  }

  void removeImage() {
    selectedImage = null;
    webImage = null;
    notifyListeners();
  }

  bool get hasImage => selectedImage != null;
}
