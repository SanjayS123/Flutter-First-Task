//import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'dart:typed_data';
import 'package:flutter/foundation.dart';

/*
->this is for image pick from camera and gallery

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (image != null) {
      return File(image.path);
    }
    return null;
  }

  static Future<File?> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      return File(image.path);
    }
    return null;
  }
}
*/

//-> this is for web support
class PickedImage {
  final Uint8List? bytes; // For web
  final String? path; // For mobile
  final String? name; // File name

  PickedImage({this.bytes, this.path, this.name});

  String get displayName {
    if (name == null) return "Image attached";
    return name!.replaceFirst(RegExp(r'^scaled_'), '');
  }
}

class ImagePickerServices {
  static final ImagePicker _picker = ImagePicker();

  static Future<PickedImage?> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    if (image == null) return null;
    if (kIsWeb) {
      final bytes = await image.readAsBytes();
      return PickedImage(bytes: bytes, name: image.name);
    }
    return PickedImage(path: image.path, name: image.name);
  }

  static Future<PickedImage?> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image == null) return null;
    if (kIsWeb) {
      final bytes = await image.readAsBytes();
      return PickedImage(bytes: bytes, name: image.name);
    }
    return PickedImage(path: image.path, name: image.name);
  }
}
