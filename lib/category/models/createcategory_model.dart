import 'dart:io';
//import 'dart:convert';

class CreateCategoryModel {
  final String categoryName;
  final String categoryDescription;
  final File? categoryImage;

  CreateCategoryModel({
    required this.categoryName,
    required this.categoryDescription,
    this.categoryImage,
  });
/* it does not use

  // Helper to convert the file to Base64 if your API expects a string
  Future<Map<String, dynamic>> toJson() async {
    String? base64Image;
    if (categoryImage != null) {
      List<int> imageBytes = await categoryImage!.readAsBytes();
      base64Image = base64Encode(imageBytes);
    }

    return {
      'CategoryName': categoryName,
      'CategoryDescription': categoryDescription,
      'CategoryImage': base64Image,
    };
  }*/
}