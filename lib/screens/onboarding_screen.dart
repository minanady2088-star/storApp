import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stor_app/screens/main_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OnboardingScreen extends StatefulWidget {
  static const String id = 'onboarding_screen';
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.surface,
                  colorScheme.background,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                isLastPage = index == 2;
              });
            },
            children: [
              buildPage(
                urlImage:
                    'https://cdn-icons-png.flaticon.com/512/3594/3594363.png',
                title: 'Discover the Best',
                subtitle:
                    'Find what you love at the most affordable prices, curated just for you.',
              ),
              buildPage(
                urlImage:
                    'https://cdn-icons-png.flaticon.com/512/2769/2769458.png',
                title: 'Lightning Fast Delivery',
                subtitle:
                    'Track your order in real-time and receive it securely at your doorstep.',
              ),
              buildPage(
                urlImage:
                    'https://cdn-icons-png.flaticon.com/512/411/411712.png',
                title: 'Secure Payments',
                subtitle:
                    'Pay with ease using our encrypted and highly secure payment gateways.',
              ),
            ],
          ),
          // Bottom Controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: colorScheme.background.withOpacity(0.8),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: isLastPage
                  ? ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        minimumSize: const Size.fromHeight(60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 5,
                        shadowColor: colorScheme.primary.withOpacity(0.5),
                      ),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () async {
                        Navigator.of(context)
                            .pushReplacementNamed(MainScreen.id);
                      },
                    ).animate().fade().scale()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () => _controller.jumpToPage(2),
                          style: TextButton.styleFrom(
                            foregroundColor:
                                colorScheme.onSurface.withOpacity(0.6),
                          ),
                          child: const Text('Skip',
                              style: TextStyle(fontSize: 16)),
                        ),
                        SmoothPageIndicator(
                          controller: _controller,
                          count: 3,
                          effect: ExpandingDotsEffect(
                            spacing: 8,
                            dotColor: colorScheme.onSurface.withOpacity(0.2),
                            activeDotColor: colorScheme.primary,
                            dotHeight: 8,
                            dotWidth: 8,
                            expansionFactor: 3,
                          ),
                          onDotClicked: (index) => _controller.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeIn,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _controller.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: colorScheme.primary,
                            foregroundColor: theme.colorScheme.onPrimary,
                            padding: const EdgeInsets.all(12),
                          ),
                          icon: const Icon(Icons.arrow_forward_ios, size: 20),
                        ),
                      ],
                    ),
            ),
          ).animate().slideY(begin: 1.0, duration: 600.ms, curve: Curves.easeOutCubic),
        ],
      ),
    );
  }

  Widget buildPage({
    required String urlImage,
    required String title,
    required String subtitle,
  }) {
    final theme = Theme.of(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image with a smooth floating animation
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  blurRadius: 40,
                  spreadRadius: 10,
                )
              ],
            ),
            child: Image.network(
              urlImage,
              fit: BoxFit.contain,
              width: 180,
              height: 180,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, size: 100),
            ),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .moveY(begin: -10, end: 10, duration: 2.seconds, curve: Curves.easeInOut),
          const SizedBox(height: 64),
          Text(
            title,
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ).animate().fade(duration: 600.ms).slideY(begin: 0.2, curve: Curves.easeOutQuad),
          const SizedBox(height: 24),
          Text(
            subtitle,
            style: TextStyle(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
              fontSize: 16,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ).animate().fade(delay: 200.ms, duration: 600.ms).slideY(begin: 0.2, curve: Curves.easeOutQuad),
          const SizedBox(height: 100), // padding for the bottom sheet
        ],
      ),
    );
  }
}
