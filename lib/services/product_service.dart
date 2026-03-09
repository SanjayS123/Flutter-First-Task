import 'dart:convert';
//import 'dart:js_interop';
import 'package:http/http.dart' as http;
import 'package:categoryapi/models/product_model.dart';
import 'package:categoryapi/constants/api_constants.dart';

class Productservice {
  //static const String apiurl = "http://192.168.1.45/api/products/Create";
  static Future<bool> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse("${ApiConstants.baseUrl}/products/Create"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      throw Exception(
        "Failed to create product. Status Code:${response.statusCode}",
      );
    }
  }
}
