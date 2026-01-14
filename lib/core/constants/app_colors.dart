import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = deepPurple;
  // Actual colors based on common "Sisterhood" palettes or the description:
  static const Color deepPurple = Color(0xFF4A148C);
  static const Color purple = Color(0xFF7B1FA2);
  static const Color pink = Color(0xFFE91E63);
  static const Color lightPink = Color(0xFFF8BBD0);
  static const Color background = Color(0xFFF3E5F5); // Very light purple
  static const Color white = Colors.white;
  static const Color textDark = Color(0xFF2D0C3F); // Dark purple for text
  static const Color textLight = Colors.white;
  
  static const LinearGradient headerGradient = LinearGradient(
    colors: [deepPurple, pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
