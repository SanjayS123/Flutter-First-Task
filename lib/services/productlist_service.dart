import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:categoryapi/models/productlist_model.dart';
import 'package:categoryapi/constants/api_constants.dart';

class Productservice {
  //static const String baseUrl = "http://192.168.1.45/api/products/GetAll";

  static Future<List<ProductList>> fetchProductLists() async {
    final response = await http.get(Uri.parse("${ApiConstants.baseUrl}/products/GetAll"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductList.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}
