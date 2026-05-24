import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stor_app/screens/onboarding_screen.dart';
import 'package:stor_app/screens/main_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatefulWidget {
  static const String id = 'splash_screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkFirstSeen();
  }

  Future<void> _checkFirstSeen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool _seen = (prefs.getBool('seen_onboarding') ?? false);

    // تم زيادة الوقت قليلاً لإعطاء فرصة للأنيميشن لتظهر بجمالها
    await Future.delayed(const Duration(milliseconds: 3500));

    if (!mounted) return;

    if (_seen) {
      // توجيه المستخدم إلى الشاشة الرئيسية التي تحتوي على الشريط السفلي
      Navigator.pushReplacementNamed(context, MainScreen.id);
    } else {
      await prefs.setBool('seen_onboarding', true);
      Navigator.pushReplacementNamed(context, OnboardingScreen.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Vibrant Animated Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF312E81), // Deep Indigo
                  Color(0xFF4F46E5), // Primary Indigo
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 2. Animated Abstract Background Shapes
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            )
                .animate(
                    onPlay: (controller) => controller.repeat(reverse: true))
                .scaleXY(
                    begin: 1.0,
                    end: 1.3,
                    duration: 3.seconds,
                    curve: Curves.easeInOut)
                .move(
                    begin: const Offset(0, 0),
                    end: const Offset(-20, 20),
                    duration: 3.seconds),
          ),
          Positioned(
            bottom: -150,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            )
                .animate(
                    onPlay: (controller) => controller.repeat(reverse: true))
                .scaleXY(
                    begin: 1.0,
                    end: 1.2,
                    duration: 4.seconds,
                    curve: Curves.easeInOut)
                .move(
                    begin: const Offset(0, 0),
                    end: const Offset(30, -30),
                    duration: 4.seconds),
          ),

          // 3. Glassmorphism Blur Effect over the shapes
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.transparent),
          ),

          // 4. Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Logo Container
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 30,
                        spreadRadius: 10,
                      )
                    ],
                    border: Border.all(
                        color: Colors.white.withOpacity(0.5), width: 1.5),
                  ),
                  child: const Icon(
                    Icons.shopping_cart_checkout,
                    size: 80,
                    color: Colors.white,
                  ),
                )
                    .animate()
                    .scale(
                        begin: const Offset(0, 0),
                        end: const Offset(1, 1),
                        duration: 800.ms,
                        curve: Curves.easeOutBack)
                    .then()
                    .shimmer(
                        duration: 1200.ms, color: Colors.white.withOpacity(0.8))
                    .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true))
                    .moveY(
                        begin: -5,
                        end: 5,
                        duration: 2.seconds,
                        curve: Curves.easeInOut),

                const SizedBox(height: 40),

                // Animated Title
                const Text(
                  'STOR APP',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 8,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: 500.ms, duration: 800.ms)
                    .slideY(begin: 0.5, curve: Curves.easeOutCubic)
                    .then()
                    .shimmer(duration: 2.seconds, color: Colors.white70),

                const SizedBox(height: 16),

                // Subtitle
                Text(
                  'Premium Shopping Experience',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.8),
                    letterSpacing: 1.5,
                  ),
                )
                    .animate()
                    .fadeIn(delay: 1000.ms, duration: 800.ms)
                    .slideY(begin: 0.5, curve: Curves.easeOutCubic),
              ],
            ),
          ),

          // 5. Custom Loading Indicator at the bottom
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 45,
                height: 45,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                  backgroundColor: Colors.white.withOpacity(0.2),
                ),
              ).animate().fadeIn(delay: 1500.ms, duration: 800.ms),
            ),
          ),
        ],
      ),
    );
  }
}
