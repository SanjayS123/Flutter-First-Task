import 'package:categoryapi/category/models/detailcategory_model.dart';
import 'package:categoryapi/category/services/detailcategory_services.dart';
import 'package:flutter/material.dart';

class DetailCategoryProvider with ChangeNotifier {
  final DetailCategoryServices _categoryService = DetailCategoryServices();

  DetailCategoryModel? _category;
  bool _isLoading = false;
  String? _errorMessage;

  // getters
  DetailCategoryModel? get category => _category;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// fetch category by id
  Future<void> fetchCategoryById(int categoryId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _category = await _categoryService.getCategoryById(categoryId);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  
}