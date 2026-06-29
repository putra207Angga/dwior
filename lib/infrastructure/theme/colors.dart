import 'package:flutter/material.dart';

class POSColors {
  // Brand Colors
  static const Color primary = Color(0xFF1B4332); // Forest Green
  static const Color secondary = Color(0xFFB7B7A4); // Sage
  static const Color accentOrange = Color(0xFFFF9F1C); // Warm Orange
  static const Color accentBlue = Color(0xFF2EC4B6); // Teal
  static const Color accent = Color(0xFF2EC4B6); // Alias for accentBlue

  // Status Colors
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color error = Color(0xFFF44336); // Red
  static const Color warning = Color(0xFFFF9800); // Orange

  // Backgrounds & Neutrals
  static const Color background = Color(0xFFF8F9FA); // Light Grayish White
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE9ECEF);
  static const Color primarySubtle = Color(
    0xFFE8F3EE,
  ); // Very light forest green

  // Typography
  static const Color textPrimary = Color(0xFF212529);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textSubtle = Color(0xFFADB5BD);

  // Phase 5: Premium Mesh & Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF9F1C), Color(0xFFFFBF69)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> glassShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 15,
      offset: const Offset(0, 8),
    ),
  ];
}
