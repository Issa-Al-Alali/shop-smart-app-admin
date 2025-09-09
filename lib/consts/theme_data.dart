import 'package:flutter/material.dart';
import 'app_colors.dart';

class Styles {
  static ThemeData themeData({
    required bool isDarkTheme,
    required BuildContext context,
  }) {
    return ThemeData(
      // --- Core Colors ---
      scaffoldBackgroundColor: isDarkTheme
          ? AppColors.darkScaffoldColor
          : AppColors.lightScaffoldColor,
      cardColor: isDarkTheme
          ? AppColors.darkCardColor
          : AppColors.lightCardColor,
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,

      // Define colorScheme for better semantic use of colors
      colorScheme: ColorScheme.fromSeed(
        seedColor: isDarkTheme ? AppColors.darkAccentColor : AppColors.lightAccentColor, // A base for the color scheme
        brightness: isDarkTheme ? Brightness.dark : Brightness.light,
        primary: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
        onPrimary: isDarkTheme ? Colors.black : Colors.white, // Text/icons on primary color
        secondary: isDarkTheme ? AppColors.darkAccentColor.withOpacity(0.8) : AppColors.lightAccentColor.withOpacity(0.8), // A slightly less prominent accent
        onSecondary: Colors.white, // Text/icons on secondary color
        surface: isDarkTheme ? AppColors.darkCardColor : AppColors.lightCardColor,
        onSurface: isDarkTheme ? AppColors.darkTextColor : AppColors.lightTextColor,
        background: isDarkTheme ? AppColors.darkScaffoldColor : AppColors.lightScaffoldColor,
        onBackground: isDarkTheme ? AppColors.darkTextColor : AppColors.lightTextColor,
        error: AppColors.errorColor, // Use the common error color
        onError: Colors.white, // Text on error color
      ),

      // --- AppBar Theme ---
      appBarTheme: AppBarTheme(
        iconTheme: IconThemeData(
          color: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary, // Icons in app bar
        ),
        backgroundColor: isDarkTheme
            ? AppColors.darkScaffoldColor
            : AppColors.lightScaffoldColor,
        elevation: 1, // Slight elevation for definition
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
          fontSize: 20, // Slightly larger title
          fontWeight: FontWeight.bold, // Bold title
        ),
      ),

      // --- Text Theme (Optional, but good for consistency) ---
      textTheme: TextTheme(
          bodyLarge: TextStyle( // Default text style for most content
            color: isDarkTheme ? AppColors.darkTextColor : AppColors.lightTextColor,
            fontSize: 16,
          ),
          bodyMedium: TextStyle(
            color: isDarkTheme ? AppColors.darkTextColor : AppColors.lightTextColor,
            fontSize: 14,
          ),
          headlineSmall: TextStyle( // For smaller headings
            color: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle( // Used for ListTile titles, etc.
            color: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          labelLarge: TextStyle( // For button text
            color: isDarkTheme ? Colors.white : Colors.white, // Text on buttons will typically be white for accent colors
            fontSize: 16,
            fontWeight: FontWeight.w600,
          )
      ),

      // --- Input Decoration Theme ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDarkTheme
            ? AppColors.darkCardColor.withOpacity(0.7) // Slightly transparent dark card for input
            : AppColors.lightCardColor, // White for light mode input fields
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16), // More vertical padding
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: isDarkTheme ? AppColors.darkCardColor : Colors.grey.shade300, // Softer border
          ),
          borderRadius: BorderRadius.circular(10), // Slightly more rounded
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2, // Thicker focused border
            color: isDarkTheme ? AppColors.darkAccentColor : AppColors.lightAccentColor, // Accent color for focused
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: Theme.of(context).colorScheme.error,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2, // Thicker focused error border
            color: Theme.of(context).colorScheme.error,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        hintStyle: TextStyle( // Style for hint text
          color: isDarkTheme ? AppColors.darkTextColor.withOpacity(0.6) : AppColors.lightTextColor.withOpacity(0.6),
        ),
      ),

      // --- Button Themes (Important for e-commerce CTAs) ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white, // Text color on button
          backgroundColor: isDarkTheme ? AppColors.darkAccentColor : AppColors.lightAccentColor, // Button background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // Rounded corners for buttons
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: isDarkTheme ? AppColors.darkAccentColor : AppColors.lightAccentColor,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
          side: BorderSide(
            color: isDarkTheme ? AppColors.darkPrimary : AppColors.lightPrimary,
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // --- Other UI Elements (Optional) ---
      // For example, to adjust card appearance further:
      cardTheme: CardTheme(
        elevation: 3, // Subtle shadow for cards
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12), // More rounded card corners
        ),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Some margin around cards
      ),
    );
  }
}