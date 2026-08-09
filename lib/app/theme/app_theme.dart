import 'package:flutter/material.dart';

class AppTheme {
  // Brand shared colors
  static const Color primaryViolet = Color(0xFF7C3AED);
  static const Color secondaryTeal = Color(0xFF0D9488);

  // Priority shared colors
  static const Color priorityHigh = Color(0xFFEF4444);
  static const Color priorityMedium = Color(0xFFF59E0B);
  static const Color priorityLow = Color(0xFF10B981);

  // Category shared colors
  static const Map<String, Color> categoryColors = {
    'health': Color(0xFFEC4899), // Hot Pink
    'office': Color(0xFF3B82F6), // Bright Blue
    'finance': Color(0xFF10B981), // Emerald Green
    'family': Color(0xFF8B5CF6), // Lavender Purple
    'personalDevelopment': Color(0xFFF59E0B), // Amber Yellow
    'household': Color(0xFF06B6D4), // Cyan Blue
    'other': Color(0xFF6B7280), // Cool Grey
  };

  // Currently Active Theme Colors (Defaulting to Light Theme)
  static Color darkBg = const Color(0xFFF9FAFB); // Legacy reference name
  static Color cardBg = const Color(0xFFFFFFFF);
  static Color textPrimary = const Color(0xFF111827);
  static Color textSecondary = const Color(0xFF6B7280);

  static void setLightMode() {
    darkBg = const Color(0xFFF9FAFB);
    cardBg = const Color(0xFFFFFFFF);
    textPrimary = const Color(0xFF111827);
    textSecondary = const Color(0xFF6B7280);
  }

  static void setDarkMode() {
    darkBg = const Color(0xFF0C0C10);
    cardBg = const Color(0xFF14141E);
    textPrimary = const Color(0xFFF3F4F6);
    textSecondary = const Color(0xFF9CA3AF);
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      primaryColor: primaryViolet,
      colorScheme: const ColorScheme.light(
        primary: primaryViolet,
        secondary: secondaryTeal,
        surface: Color(0xFFFFFFFF),
        onSurface: Color(0xFF111827),
        onSurfaceVariant: Color(0xFF6B7280),
      ),
      cardTheme: const CardThemeData(
        color: Color(0xFFFFFFFF),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF9FAFB),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFF111827),
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: Color(0xFF111827)),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: TextStyle(color: Color(0xFF111827)),
        menuStyle: MenuStyle(backgroundColor: WidgetStateProperty.all(const Color(0xFFFFFFFF))),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: Color(0xFF111827),
          fontSize: 32,
          fontWeight: FontWeight.bold,
          letterSpacing: -1.0,
        ),
        titleMedium: TextStyle(
          color: Color(0xFF111827),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: Color(0xFF111827), fontSize: 15),
        bodyMedium: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFFFF),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryViolet, width: 1.5),
        ),
        hintStyle: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
        labelStyle: TextStyle(color: Color(0xFF6B7280), fontSize: 14),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0C0C10),
      primaryColor: primaryViolet,
      colorScheme: const ColorScheme.dark(
        primary: primaryViolet,
        secondary: secondaryTeal,
        surface: Color(0xFF14141E),
        onSurface: Color(0xFFF3F4F6),
        onSurfaceVariant: Color(0xFF9CA3AF),
      ),
      cardTheme: const CardThemeData(
        color: Color(0xFF14141E),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0C0C10),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFFF3F4F6),
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: Color(0xFFF3F4F6)),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: TextStyle(color: Color(0xFFF3F4F6)),
        menuStyle: MenuStyle(backgroundColor: WidgetStateProperty.all(const Color(0xFF14141E))),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: Color(0xFFF3F4F6),
          fontSize: 32,
          fontWeight: FontWeight.bold,
          letterSpacing: -1.0,
        ),
        titleMedium: TextStyle(
          color: Color(0xFFF3F4F6),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: Color(0xFFF3F4F6), fontSize: 15),
        bodyMedium: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF14141E),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryViolet, width: 1.5),
        ),
        hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
        labelStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
      ),
    );
  }
}
