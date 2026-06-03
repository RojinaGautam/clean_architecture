import 'package:flutter/material.dart';
 
class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "This is product detail page",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
 