import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:categoryapi/models/productdetail_model.dart';
import 'package:categoryapi/constants/api_constants.dart';

class ProductdetailService {
  //static const String baseUrl = "http://192.168.1.45/api/products/";

  static Future<ProductDetail> fetchProductById(int productId) async {
    final response = await http.get(Uri.parse("${ApiConstants.baseUrl}/products/$productId"));

    if (response.statusCode == 200) {
      return ProductDetail.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        "Failed to load product details. Status Code:${response.statusCode}",
      );
    }
  }
}
