import 'package:flutter/material.dart';

class AppColors {
  // Primary colors matching the travel app design
  static const Color primaryBlue = Color(0xFF4285F4);
  static const Color lightBlue = Color(0xFF6FA8DC);
  static const Color darkBlue = Color(0xFF4A90A4);
  static const Color tealGradientStart = Color(0xFF4A90A4);
  static const Color tealGradientEnd = Color(0xFF6FA8DC);
  
  // Background colors
  static const Color lightBackground = Color(0xFFF8F9FA);
  static const Color cardBackground = Colors.white;
  static const Color inputBackground = Color(0xFFF5F7FA);
  
  // Text colors
  static const Color textPrimary = Color(0xFF2E3E50);
  static const Color textSecondary = Color(0xFF7D8597);
  static const Color textLight = Color(0xFF9E9E9E);
  
  // Social media colors
  static const Color googleRed = Color(0xFFEA4335);
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color twitterBlue = Color(0xFF1DA1F2);
  
  // Other colors
  static const Color borderColor = Color(0xFFE9ECEF);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color errorRed = Color(0xFFE53E3E);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color promoBackground = Color(0xFFF0F8FF);
  
  // Gradient colors
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF4A90A4),
      Color(0xFF6FA8DC),
    ],
  );
  
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF4285F4),
      Color(0xFF4285F4),
    ],
  );
}