import 'dart:convert';
import 'package:categoryapi/models/editproduct_model.dart';
import 'package:http/http.dart' as http;

class EditproductService {
  static const String baseUrl = "http://192.168.1.45 /api/products";
  static Future<bool> updateProduct(int productId, EditProduct product) async {
    final url = Uri.parse("$baseUrl/Update/$productId");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    } else {
      throw Exception(
        "Failed to update product. Status Code: ${response.statusCode}",
      );
    }
  }
}
