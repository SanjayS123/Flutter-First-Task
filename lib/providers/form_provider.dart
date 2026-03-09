import 'dart:io';

import 'package:categoryapi/category/models/createcategory_model.dart';
import 'package:categoryapi/category/services/createcategory_services.dart';
import 'package:categoryapi/providers/image_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoryFormProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final TextEditingController categoryNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final CategoryUploadService _service = CategoryUploadService();

  @override
  void dispose() {
    categoryNameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  String? validateCategoryName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a category name';
    }
    if (value.length < 3) {
      return 'Category name must be at least 3 characters long';
    }
    return null;
  }

  String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a description';
    }
    if (value.length < 10) {
      return 'Description must be at least 10 characters long';
    }
    return null;
  }

  Future<void> submitForm(BuildContext context) async {
    final imageProvider = context.read<CategoryImageProvider>();

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!imageProvider.hasImage) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select an image')));
      return;
    }

    //debugPrint('Category Name: ${categoryNameController.text}');
    //debugPrint('Description: ${descriptionController.text}');
    //debugPrint('Image: ${imageProvider.selectedImage!.name}');

    final model = CreateCategoryModel(
      categoryName: categoryNameController.text.trim(),
      categoryDescription: descriptionController.text.trim(),
      categoryImage: kIsWeb ? null : File(imageProvider.selectedImage!.path),
    );

    final success = await _service.uploadCategory(
      model,
      webImageBytes: imageProvider.webImage,
      webImageName: imageProvider.selectedImage!.name,
    );

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Category saved successfully')),
      );
      categoryNameController.clear();
      descriptionController.clear();
      imageProvider.removeImage();

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to save category')));
    }

    //clearForm(imageProvider); -> clear after save
  }

  /*
  void clearForm(CategoryImageProvider imageProvider) {
  categoryNameController.clear();
  descriptionController.clear();
  imageProvider.removeImage();
}*/
}
