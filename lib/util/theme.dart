import 'package:flutter/material.dart';

class AppColors {
  // Primary brand colors
  static const maroon = Color(0xFF891035);
  static const maroonDark = Color(0xFF5D0B24); // Darker shade for gradients
  static const maroonLight = Color(0xFFCE3B6A); // Lighter accent for gradients
  
  static const white = Color(0xFFFFFFFF);
  static const green = Colors.green;
  
  // Premium Background & Surface colors
  static const backgroundLight = Color(0xFFF9F9F9); // Very light grey
  static const surfaceWhite = Color(0xFFFFFFFF);
  static const surfaceCard = Color(0xFFFAFAFA); // Soft card bg

  // Text colors
  static const textDark = Color(0xFF1A1A1A);
  static const textMuted = Color(0xFF777777);
  static const textLight = Color(0xFFAAAAAA);

  // Border & Shadows
  static const borderLight = Color(0xFFE5E5E5);
  static const shadowColor = Color(0x1A000000); // 10% black

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [maroon, maroonLight],
  );

  static const LinearGradient premiumGreenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF28A745), Color(0xFF20C997)],
  );
}