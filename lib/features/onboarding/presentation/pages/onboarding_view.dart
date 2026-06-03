import 'package:clean_architecture/features/auth/presentation/pages/login_view.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingData {
  final String image;
  final String title;
  final String subtitle;
  final String description;

  const _OnboardingData({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.description,
  });
}

class _OnboardingViewState extends State<OnboardingView> {
  static const Color brandGreen = Color(0xFF22B14C);

  final PageController _pageController = PageController();

  int currentIndex = 0;

  final List<_OnboardingData> pages = [
    const _OnboardingData(
      image: 'assets/images/onboarding_page_1.png',
      title: 'Freshness at Your',
      subtitle: 'Doorstep',
      description:
          'Discover the finest selection of organic fruits and vegetables, delivered directly from local farms to your home.',
    ),

    const _OnboardingData(
      image: 'assets/images/onboarding_page_2.png',
      title: 'Speedy & Reliable',
      subtitle: 'Delivery',
      description:
          'Our dedicated riders ensure your groceries arrive within 30 minutes, keeping your food fresh and your schedule on track.',
    ),

    const _OnboardingData(
      image: 'assets/images/onboarding_page_3.png',
      title: 'Effortless & Secure',
      subtitle: 'Checkout',
      description:
          'Experience a seamless payment process with our multiple secure payment options, ensuring your data is always protected.',
    ),
  ];

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
    );
  }

  void nextPage() {
    if (currentIndex == pages.length - 1) {
      goToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget buildDot(int index) {
    bool isActive = currentIndex == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),

      width: isActive ? 24 : 8,
      height: 8,

      decoration: BoxDecoration(
        color: isActive ? brandGreen : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isLastPage = currentIndex == pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: Align(
                alignment: Alignment.centerRight,

                child: GestureDetector(
                  onTap: goToLogin,

                  child: const Text(
                    'Skip',

                    style: TextStyle(
                      color: brandGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,

                itemCount: pages.length,

                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },

                itemBuilder: (context, index) {
                  final page = pages[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),

                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(30),

                          child: Image.asset(
                            page.image,
                            height: 330,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Small Heading
                        if (index == 0)
                          const Text(
                            'WELCOME TO FRESHCART',

                            style: TextStyle(
                              color: brandGreen,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),

                        if (index == 0) const SizedBox(height: 14),

                        // Title
                        Text(
                          '${page.title}\n${page.subtitle}',
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                            color: Color(0xFF222222),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Description
                        Text(
                          page.description,
                          textAlign: TextAlign.center,

                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade600,
                            height: 1.6,
                          ),
                        ),

                        const Spacer(),

                        // Dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.length,
                            (index) => buildDot(index),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Button
                        SizedBox(
                          width: double.infinity,
                          height: 58,

                          child: ElevatedButton(
                            onPressed: nextPage,

                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandGreen,
                              foregroundColor: Colors.white,

                              elevation: 0,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isLastPage ? 'Get Started' : 'Next',

                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                const SizedBox(width: 10),

                                const Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
