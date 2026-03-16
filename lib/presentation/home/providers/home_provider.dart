import 'package:flutter/material.dart';
import '../../../data/dummy/dummy_products.dart';
import '../../../data/models/product_model.dart';


class HomeProvider extends ChangeNotifier {
  List<ProductModel> _products = [];
  String _selectedCategory = 'All';

  List<ProductModel> get products => _products;
  String get selectedCategory => _selectedCategory;

  void loadProducts() {
    _products = dummyProducts;
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;

    if (category == 'All') {
      _products = dummyProducts;
    } else {
      _products = dummyProducts
          .where((p) => p.category == category)
          .toList();
    }

    notifyListeners();
  }
}
