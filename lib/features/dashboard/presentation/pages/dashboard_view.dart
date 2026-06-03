import 'package:clean_architecture/features/dashboard/presentation/pages/product_detail.dart';
import 'package:clean_architecture/features/dashboard/presentation/pages/product_listing.dart';
import 'package:clean_architecture/features/dashboard/presentation/pages/profile.dart';
import 'package:flutter/material.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ProductListing(),
    ProductDetail(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF4CAF50),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color brandGreen = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Container(
              color: const Color(0xFFDDE8D8),
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 16,
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.menu,
                    color: brandGreen,
                  ),
                  SizedBox(width: 14),
                  Text(
                    "FreshCart",
                    style: TextStyle(
                      color: brandGreen,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.notifications,
                    color: brandGreen,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Material(
                elevation: 6,
                borderRadius: BorderRadius.circular(30),
                shadowColor: Colors.black26,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search fresh groceries.............",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // BANNER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SizedBox(
                  height: 230,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      // IMAGE
                      Image.asset(
                        "assets/images/dashboard.png",
                        height: 230,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      // OVERLAY
                      Container(
                        height: 230,
                        width: double.infinity,
                        color: Colors.black.withValues(alpha: 0.22),
                      ),

                      // LIMITED OFFER
                      Positioned(
                        top: 22,
                        left: 22,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            "LIMITED OFFER",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      // TITLE
                      const Positioned(
                        top: 78,
                        left: 22,
                        child: Text(
                          "Fresh Summer\nFruits",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            height: 1.25,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      // SUBTITLE RIGHT BOTTOM
                      Positioned(
                        right: 22,
                        bottom: 34,
                        child: Text(
                          "Get up to 30% OFF today",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.95),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      // BUTTON
                      Positioned(
                        left: 22,
                        bottom: 26,
                        child: SizedBox(
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandGreen,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 34,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              elevation: 0,
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Shop Now",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // INDICATORS
                      Positioned(
                        bottom: 16,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 36,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.white54,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.white54,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // CATEGORY TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Shop by Category",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "See All",
                    style: TextStyle(
                      color: brandGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // CATEGORIES
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryWidget(
                    icon: Icons.restaurant,
                    title: "Fruits",
                  ),
                  CategoryWidget(
                    icon: Icons.eco,
                    title: "Vegetables",
                  ),
                  CategoryWidget(
                    icon: Icons.water_drop,
                    title: "Dairy",
                  ),
                  CategoryWidget(
                    icon: Icons.bakery_dining,
                    title: "Bakery",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // POPULAR TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Popular Near You",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "View More",
                    style: TextStyle(
                      color: brandGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // PRODUCTS
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // ROW 1
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard1.png",
                          title: "Organic Red Tomatoes",
                          weight: "500g",
                          price: "\$4.50",
                        ),
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard2.png",
                          title: "Farm Fresh Whole Milk",
                          weight: "1 Gallon",
                          price: "\$5.99",
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18),

                  // ROW 2
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard3.png",
                          title: "Fresh Summer Fruits",
                          weight: "1 kg",
                          price: "\$7.99",
                        ),
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard4.png",
                          title: "Fresh Butter Croissant",
                          weight: "2 pcs",
                          price: "\$3.99",
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18),

                  // ROW 3
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard2.png",
                          title: "Pure Dairy Milk",
                          weight: "500ml",
                          price: "\$2.99",
                        ),
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: ProductCard(
                          image: "assets/images/dashboard.png",
                          title: "Mixed Fresh Fruits",
                          weight: "2 kg",
                          price: "\$9.50",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryWidget extends StatelessWidget {
  final IconData icon;
  final String title;

  const CategoryWidget({
    super.key,
    required this.icon,
    required this.title,
  });

  static const Color brandGreen = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: const Color(0xFFEAF8EC),
          child: Icon(
            icon,
            color: brandGreen,
            size: 28,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String weight;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.weight,
    required this.price,
  });

  static const Color brandGreen = Color(0xFF4CAF50);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          // TITLE
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 4),

          // WEIGHT
          Text(
            weight,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 10),

          // PRICE
          Row(
            children: [
              Text(
                price,
                style: const TextStyle(
                  color: brandGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              const CircleAvatar(
                radius: 14,
                backgroundColor: brandGreen,
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}