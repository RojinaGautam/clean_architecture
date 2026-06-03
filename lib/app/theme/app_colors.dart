import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF22B14C);
  static const Color primaryDark = Color(0xFF168A38);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA726);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF22B14C),
      Color(0xFF168A38),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.25),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ];
}