import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:stor_app/services/cart_service.dart';

class CartPage extends StatelessWidget {
  static const String id = 'cart_screen';
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('My Cart'),
        centerTitle: true,
      ),
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: CartService().cartItemsNotifier,
        builder: (context, cartItems, child) {
          // إذا كانت السلة فارغة
          if (cartItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.remove_shopping_cart_outlined,
                      size: 80, color: colorScheme.onSurface.withOpacity(0.2)),
                  const SizedBox(height: 16),
                  Text('Your cart is empty',
                      style: TextStyle(
                          fontSize: 20,
                          color: colorScheme.onSurface.withOpacity(0.5),
                          fontWeight: FontWeight.bold)),
                ],
              ).animate().fadeIn().slideY(begin: 0.2),
            );
          }

          // حساب التكلفة الإجمالية
          double total = 0;
          for (var item in cartItems) {
            // تنظيف السعر من علامة $ لكي يمكن حسابه برمجياً
            double price = double.tryParse(
                    item.price.replaceAll(RegExp(r'[^0-9.]'), '')) ??
                0;
            total += price * item.quantity;
          }

          return Column(
            children: [
              // قائمة المشتريات
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: cartItems.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // صورة المنتج بالخلفية البيضاء
                          Container(
                            width: 80,
                            height: 80,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Image.network(item.imageUrl,
                                fit: BoxFit.contain),
                          ),
                          const SizedBox(width: 16),
                          // التفاصيل
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: colorScheme.primary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text('Size: ${item.size}',
                                    style: TextStyle(
                                        color: colorScheme.onSurface
                                            .withOpacity(0.5),
                                        fontSize: 14)),
                                const SizedBox(height: 8),
                                Text(item.price,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: colorScheme.secondary)),
                              ],
                            ),
                          ),
                          // زر الحذف والكمية
                          Column(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.redAccent),
                                onPressed: () =>
                                    CartService().removeFromCart(item),
                              ),
                              Text('x${item.quantity}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                            ],
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(delay: (100 * index).ms)
                        .slideX(begin: 0.2);
                  },
                ),
              ),

              // بطاقة الدفع (Checkout) في الأسفل
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(40)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    )
                  ],
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total',
                              style: TextStyle(
                                  fontSize: 20,
                                  color:
                                      colorScheme.onSurface.withOpacity(0.6))),
                          Text('\$${total.toStringAsFixed(2)}',
                              style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          // سيتم إضافة عملية الدفع هنا مستقبلاً
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(60),
                          backgroundColor: colorScheme.primary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          elevation: 10,
                          shadowColor: colorScheme.primary.withOpacity(0.3),
                        ),
                        child: const Text('Checkout',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ).animate().slideY(begin: 1.0, curve: Curves.easeOutCubic),
            ],
          );
        },
      ),
    );
  }
}
