import 'package:flutter/material.dart';

class AppTextStyles {
  // Headings
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  
  static const TextStyle h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.25,
  );
  
  static const TextStyle h3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle h4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle h5 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle h6 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  
  // Body text
  static const TextStyle body1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle body2 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle subtitle1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  
  static const TextStyle subtitle2 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  
  // Caption and overline
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle overline = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    letterSpacing: 1.5,
  );
  
  // Button text
  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );
  
  // Custom styles
  static TextStyle get weatherTemp => const TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
  );
  
  static TextStyle get weatherCondition => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );
  
  static TextStyle get cropName => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get cropStatus => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  
  static TextStyle get appBarTitle => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get cardTitle => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get cardSubtitle => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  
  static TextStyle get errorText => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  
  static TextStyle get successText => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  
  // Apply colors to styles
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }
  
  static TextStyle withOpacity(TextStyle style, double opacity) {
    return style.copyWith(color: style.color?.withOpacity(opacity));
  }
}