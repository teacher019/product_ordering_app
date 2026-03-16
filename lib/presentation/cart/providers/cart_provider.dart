import 'package:flutter/material.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/product_model.dart';


class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => _items;

  double get totalAmount =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);

  void addToCart(ProductModel product) {
    final index =
    _items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItemModel(product: product));
    }
    notifyListeners();
  }

  void increaseQty(CartItemModel item) {
    item.quantity++;
    notifyListeners();
  }

  void decreaseQty(CartItemModel item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }
}
