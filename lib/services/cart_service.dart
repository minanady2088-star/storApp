import 'package:flutter/material.dart';

class CartItem {
  final String title;
  final String imageUrl;
  final String price;
  final String size;
  int quantity;

  CartItem({
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.size,
    this.quantity = 1,
  });
}

class CartService {
  // بناء Singleton لكي تبقى البيانات محفوظة طوال فترة تشغيل التطبيق
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  // ValueNotifier يسمح لنا بتحديث واجهة المستخدم تلقائياً عند تغيير المنتجات
  final ValueNotifier<List<CartItem>> cartItemsNotifier = ValueNotifier([]);

  void addToCart(CartItem item) {
    final items = cartItemsNotifier.value;
    // إذا كان المنتج موجوداً مسبقاً بنفس المقاس، نزيد الكمية فقط
    final existingIndex =
        items.indexWhere((i) => i.title == item.title && i.size == item.size);
    if (existingIndex >= 0) {
      items[existingIndex].quantity++;
    } else {
      items.add(item);
    }
    cartItemsNotifier.value = List.from(items); // إعلام الواجهة بالتحديث
  }

  void removeFromCart(CartItem item) {
    final items = cartItemsNotifier.value;
    items.remove(item);
    cartItemsNotifier.value = List.from(items);
  }
}
