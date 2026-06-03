import 'dart:async';
import 'package:clean_architecture/features/onboarding/presentation/pages/onboarding_view.dart';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  static const Color brandGreen = Color(0xFF22B14C);

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                // Basket icon
                Container(
                  width: 70,
                  height: 60,

                  decoration: BoxDecoration(
                    color: brandGreen,
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: const Icon(
                    Icons.shopping_basket,
                    color: Colors.black,
                    size: 32,
                  ),
                ),

                const SizedBox(height: 16),

                // App title
                const Text(
                  'FreshCart',

                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    color: brandGreen,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 28),

                // Splash image
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),

                  child: Image.asset(
                    'assets/images/splash_page.png',
                    width: 280,
                    height: 280,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                // Tagline
                const Text(
                  'Freshness delivered to\nyour door',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B6B6B),
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 30),

                // Loading Indicator
                SizedBox(
                  width: 28,
                  height: 28,

                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: brandGreen,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
