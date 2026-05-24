import 'package:flutter/material.dart';
import 'package:stor_app/models/product_model.dart';

class FavoriteProvider with ChangeNotifier {
  final Map<dynamic, ProductModel> _favorites = {};

  Map<dynamic, ProductModel> get favorites => _favorites;

  List<ProductModel> get favoriteItems => _favorites.values.toList();

  bool isFavorite(dynamic id) {
    return _favorites.containsKey(id);
  }

  void toggleFavorite(ProductModel product) {
    if (_favorites.containsKey(product.id)) {
      _favorites.remove(product.id);
    } else {
      _favorites[product.id] = product;
    }
    notifyListeners();
  }
}