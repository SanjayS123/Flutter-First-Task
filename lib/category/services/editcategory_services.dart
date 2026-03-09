import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:categoryapi/category/models/editcategory_model.dart';
import 'package:categoryapi/constants/api_constants.dart';

class EditCategoryServices {
  Future<bool> editCategory(int categoryId, EditCategoryModel model) async {
    final url = Uri.parse("${ApiConstants.baseUrl}/Update$categoryId");

    try {
      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer ${ApiConstants.token}",
          "Content-Type": "application/json",
        },
        body: jsonEncode(model.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else {
        print("Update failed: ${response.body}");
        return false;
      }
    } catch (e) {
      print("Error updating category: $e");
      return false;
    }
  }
}
