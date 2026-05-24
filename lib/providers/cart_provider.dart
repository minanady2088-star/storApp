import 'package:flutter/material.dart';
import 'package:stor_app/models/cart_item_model.dart';
import 'package:stor_app/models/product_model.dart';

class CartProvider with ChangeNotifier {
  final Map<dynamic, CartItemModel> _items = {};

  Map<dynamic, CartItemModel> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  void addItem(ProductModel product) {
    if (_items.containsKey(product.id)) {
      _items.update(
          product.id,
          (existingCartItem) => CartItemModel(
                product: existingCartItem.product,
                quantity: existingCartItem.quantity + 1,
              ));
    } else {
      _items.putIfAbsent(
        product.id,
        () => CartItemModel(product: product, quantity: 1),
      );
    }
    notifyListeners();
  }

  void removeItem(dynamic productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void removeSingleItem(dynamic productId) {
    if (!_items.containsKey(productId)) {
      return;
    }
    if (_items[productId]!.quantity > 1) {
      _items.update(
          productId,
          (existingCartItem) => CartItemModel(
                product: existingCartItem.product,
                quantity: existingCartItem.quantity - 1,
              ));
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}