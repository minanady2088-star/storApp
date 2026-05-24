import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stor_app/core/theme.dart';
import 'package:stor_app/screens/home_page.dart';
import 'package:stor_app/screens/update_product_page.dart';
import 'package:stor_app/screens/splash_screen.dart';
import 'package:stor_app/screens/onboarding_screen.dart';
import 'package:stor_app/screens/product_details_page.dart';
import 'package:stor_app/providers/favorite_provider.dart';
import 'package:stor_app/screens/main_screen.dart';
import 'package:stor_app/screens/cart_page.dart';
import 'package:stor_app/screens/profile_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: const StoreApp(),
    ),
  );
}

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode
          .light, // تم تثبيت الثيم الفاتح مؤقتاً عشان تشوف الألوان اللي غيرتها
      routes: {
        SplashScreen.id: (context) => const SplashScreen(),
        OnboardingScreen.id: (context) => const OnboardingScreen(),
        HomePage.id: (context) => const HomePage(),
        UpdateProductPage.id: (context) => UpdateProductPage(),
        ProductDetailsPage.id: (context) => const ProductDetailsPage(),
        MainScreen.id: (context) => const MainScreen(),
        CartPage.id: (context) => const CartPage(),
        ProfilePage.id: (context) => const ProfilePage(),
      },
      initialRoute: SplashScreen.id,
    );
  }
}
