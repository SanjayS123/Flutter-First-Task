import 'package:categoryapi/category/models/listcategory_model.dart';
import 'package:categoryapi/category/services/listcategory_services.dart';
//import 'package:categoryapi/models/category_model.dart';
//import 'package:categoryapi/services/category_service.dart';
import 'package:flutter/material.dart';

class ListCategoryProvider extends ChangeNotifier {
  List<CategoryList> categories = [];
  bool isLoading = false;
  bool hasMore = true;
  String? error;

  int page = 1;
  final int pageSize = 10;

  Future<void> getCategories() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    notifyListeners();

    try {

      await Future.delayed(const Duration(seconds: 2));

      final newcategories = await Productservice.fetchProductLists(
        page: page,
        pageSize: pageSize,
      );
      categories.addAll(newcategories);
      page++;
      if (newcategories.length < pageSize) {
        hasMore = false;
      }
      error = null;
    } catch (e) {
      error = e.toString();
      isLoading = false;
    }

    isLoading = false;
    notifyListeners();
  }
}
