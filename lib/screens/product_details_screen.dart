import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:ui';
import 'package:stor_app/services/cart_service.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String imageUrl;
  final String tag;
  final String title;
  final String price;

  const ProductDetailsScreen({
    super.key,
    required this.imageUrl,
    required this.tag,
    required this.title,
    required this.price,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int selectedSize = 2; // Default selected size index
  final List<String> sizes = ['S', 'M', 'L', 'XL'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: Stack(
        children: [
          // Top Background Image with Parallax & Hero
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.58,
            child: Hero(
              tag: widget.tag,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white, // الحفاظ على خلفية بيضاء نظيفة للصورة
                ),
                padding: const EdgeInsets.only(
                    top: 60,
                    bottom: 40,
                    left: 24,
                    right:
                        24), // تقليل المسافات لتأخذ الصورة مساحة أكبر وتظهر بالكامل
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.contain, // عرض الصورة بالكامل
                ),
              ),
            ),
          ),

          // Modern Back Button (Visible on white background)
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 24,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surface, // يتكيف مع الوضعين الداكن والفاتح
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(Icons.arrow_back_ios_new,
                    color: colorScheme.primary,
                    size: 20), // أيقونة بلون التطبيق الأساسي
              ),
            ),
          ),

          // Elegant Bottom Sheet Layout
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: size.height * 0.52,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              decoration: BoxDecoration(
                color: colorScheme.background,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 30,
                    offset: const Offset(0, -10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Grab indicator
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title & Price Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.title,
                                      style: TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                        color: colorScheme.primary,
                                        height: 1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(Icons.star,
                                            color: colorScheme.tertiary,
                                            size: 20),
                                        const SizedBox(width: 4),
                                        Text(
                                          '4.9 (120 Reviews)',
                                          style: TextStyle(
                                            color: colorScheme.onSurface
                                                .withOpacity(0.5),
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                widget.price,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.secondary,
                                ),
                              ),
                            ],
                          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                          const SizedBox(height: 24),

                          // Description
                          Text(
                            'Experience the ultimate comfort and style with our latest premium collection. Designed with cutting-edge materials to provide superior durability and breathability throughout your day.',
                            style: TextStyle(
                              color: colorScheme.onSurface.withOpacity(0.6),
                              height: 1.6,
                              fontSize: 15,
                            ),
                          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
                          const SizedBox(height: 32),

                          // Size Selector
                          Text(
                            'Select Size',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ).animate().fadeIn(delay: 400.ms),
                          const SizedBox(height: 16),
                          Row(
                            children: List.generate(sizes.length, (index) {
                              final isSelected = selectedSize == index;
                              return GestureDetector(
                                onTap: () =>
                                    setState(() => selectedSize = index),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.only(right: 16),
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? colorScheme.primary
                                        : colorScheme.surface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected
                                          ? colorScheme.primary
                                          : colorScheme.onSurface
                                              .withOpacity(0.1),
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: colorScheme.primary
                                                  .withOpacity(0.3),
                                              blurRadius: 10,
                                              offset: const Offset(0, 5),
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Center(
                                    child: Text(
                                      sizes[index],
                                      style: TextStyle(
                                        color: isSelected
                                            ? colorScheme.surface
                                            : colorScheme.onSurface,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.2),
                          const SizedBox(
                              height: 24), // مسافة إضافية في نهاية التمرير
                        ],
                      ),
                    ),
                  ),

                  // Big Add to Cart Button
                  ElevatedButton(
                    onPressed: () {
                      // 1. إضافة المنتج للسلة
                      final item = CartItem(
                        title: widget.title,
                        imageUrl: widget.imageUrl,
                        price: widget.price,
                        size: sizes[selectedSize],
                      );
                      CartService().addToCart(item);

                      // 2. إظهار إشعار احترافي (SnackBar) يطفو فوق الواجهة
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: Colors.white),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text('${widget.title} added to cart!',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white)),
                              ),
                            ],
                          ),
                          backgroundColor: Colors.green.shade600,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          margin: const EdgeInsets.all(24),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.surface,
                      minimumSize: const Size.fromHeight(60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 10,
                      shadowColor: colorScheme.primary.withOpacity(0.3),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag_outlined),
                        SizedBox(width: 12),
                        Text(
                          'Add to Cart',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 600.ms)
                      .scaleXY(begin: 0.9, curve: Curves.easeOutBack),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
