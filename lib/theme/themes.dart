
import 'package:flutter/material.dart';

import 'app_colors.dart';

class Themes {
  ThemeData _baseTheme(Brightness brightness) {
    return ThemeData(
      fontFamily: fontFamily,
      brightness: brightness,
      shadowColor: Colors.grey,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: Colors.white,
      cardColor: Colors.white,
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        insetPadding: const EdgeInsets.all(24),
      ),
      appBarTheme: const AppBarTheme(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: AppColors.white
        ), // Icons in yellow
      ),
      // Define text field decoration
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            // color: AppColors.mustardYellow,
          ), // Highlight with mustard yellow
        ),
        // labelStyle: const TextStyle(color: AppColors.textFieldLabelColor),
        // hintStyle: const TextStyle(color: AppColors.hintTextColor),
      ),
      // Define button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary, // Button background
          // foregroundColor: AppColors.lemonYellow, // Button text/icon color
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  ThemeData lightTheme() {
    final baseTheme = _baseTheme(Brightness.light);
    return baseTheme.copyWith(
      // textTheme: TextTheme(baseTheme.textTheme),
    );
  }

  ThemeData darkTheme() {
    final baseTheme = _baseTheme(Brightness.dark);
    return baseTheme.copyWith(
      // textTheme: TextTheme(baseTheme.textTheme),
    );
  }
}
