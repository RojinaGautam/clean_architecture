import 'package:flutter/material.dart';
 
class ProductListing extends StatelessWidget {
  const ProductListing({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "This is product listing page",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
 