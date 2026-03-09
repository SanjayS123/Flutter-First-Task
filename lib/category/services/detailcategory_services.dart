import 'dart:convert';
import 'package:categoryapi/category/models/detailcategory_model.dart';
import 'package:categoryapi/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class DetailCategoryServices {
  Future<DetailCategoryModel> getCategoryById(int categoryId) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.baseUrl}/categories/$categoryId"),
      headers: {
        "Authorization": "Bearer ${ApiConstants.token}",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return DetailCategoryModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load products");
    }
  }
}
