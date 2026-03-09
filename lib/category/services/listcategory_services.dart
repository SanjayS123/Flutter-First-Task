import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:categoryapi/constants/api_constants.dart';
import 'package:categoryapi/category/models/listcategory_model.dart';

class Productservice {
  static Future<List<CategoryList>> fetchProductLists({
    required int page,
    required int pageSize,
  }) async {
    final response = await http.get(
      Uri.parse(
        "${ApiConstants.baseUrl}/categories/GetAllPagination?PageNumber=$page&PageSize=$pageSize",
      ),
      headers: {
        "Authorization": "Bearer ${ApiConstants.token}",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      //final List data = jsonDecode(response.body);
      final Map<String, dynamic> json = jsonDecode(response.body);
      final List list = json['data'];
      return list.map((e) => CategoryList.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}
