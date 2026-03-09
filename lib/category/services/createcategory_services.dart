//import 'dart:io';
import 'package:categoryapi/constants/api_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:categoryapi/category/models/createcategory_model.dart';

class CategoryUploadService {
  Future<bool> uploadCategory(CreateCategoryModel data, {
    Uint8List? webImageBytes,
    String? webImageName,
  }) async {
    try {
      final uri = Uri.parse("${ApiConstants.baseUrl}/categories/Create");

      // Create the multipart request
      final request = http.MultipartRequest('POST', uri);

      request.headers.addAll({
        'Authorization': 'Bearer ${ApiConstants.token}',
        //'Content-Type':'multipart/form-data', // Optional, usually handled automatically-> not set manually
        'Accept': 'application/json',
      });

      // Add text fields
      request.fields['CategoryName'] = data.categoryName;
      request.fields['CategoryDescription'] = data.categoryDescription;
      /*
    // Add the "normal file"
    if (data.categoryImage != null) {
      var stream = http.ByteStream(data.categoryImage!.openRead());
      var length = await data.categoryImage!.length();

      var multipartFile = http.MultipartFile(
        'CategoryImage', // The key name your API expects
        stream,
        length,
        filename: data.categoryImage!.path.split('/').last,
      );

      request.files.add(multipartFile);
    }*/

      //var response = await request.send();
/*
      if (data.categoryImage != null) {
        var multipartFile = await http.MultipartFile.fromPath(
          'CategoryImage',
          data.categoryImage!.path,
        );
        request.files.add(multipartFile);
      }
*/

//  WEB IMAGE
      if (kIsWeb && webImageBytes != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'CategoryImage',
            webImageBytes,
            filename: webImageName ?? 'image.png',
          ),
        );
      }

      final response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Upload successful!");
        return true;
      } else {
        debugPrint("Upload failed.");
        return false;
      }
    } catch (e) {
      debugPrint("Upload error: $e");
      return false; // ✅ REQUIRED
    }
  }
}
