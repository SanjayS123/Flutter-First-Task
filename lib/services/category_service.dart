import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../constants/api_constants.dart';

class CategoryService {
  static Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse("${ApiConstants.baseUrl}/categories/GetAll"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((json) => Category.fromJson(json)).toList();
    } else {
      //print(response.statusCode);
      throw Exception("Failed to load categories ${response.statusCode}");
    }
  }
}
