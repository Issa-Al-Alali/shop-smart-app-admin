import 'package:flutter/material.dart';

class AppColors {
  // Light Theme Colors
  static const Color lightScaffoldColor = Color(0xFFF8F8F8); // Off-white for a softer background
  static const Color lightPrimary = Color(0xFF333333); // Dark charcoal for main text/elements
  static const Color lightCardColor = Color(0xFFFFFFFF); // Pure white for cards/surfaces
  static const Color lightAccentColor = Color(0xFFE57373); // A warm, inviting red for accents (e.g., sale, CTA)
  static const Color lightTextColor = Color(0xFF424242); // Slightly lighter than primary for general text

  // Dark Theme Colors
  static const Color darkScaffoldColor = Color(0xFF1A1A2E); // Deep, rich dark blue/purple
  static const Color darkPrimary = Color(0xFFE0E0E0); // Light grey for main text/elements in dark mode
  static const Color darkCardColor = Color(0xFF2E2E4A); // Slightly lighter dark for cards
  static const Color darkAccentColor = Color(0xFFF06292); // A vibrant pink/rose for dark mode accents
  static const Color darkTextColor = Color(0xFFC0C0C0); // Lighter grey for general text in dark mode

  // Common Colors (can be used in both themes if appropriate)
  static const Color successColor = Color(0xFF66BB6A); // Green for success messages
  static const Color warningColor = Color(0xFFFFCA28); // Yellow for warnings
  static const Color errorColor = Color(0xFFEF5350); // Red for error messages (keep as is for consistency with default error color)
}