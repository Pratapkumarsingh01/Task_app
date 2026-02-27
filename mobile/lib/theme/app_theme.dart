import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette
  static const Color primaryPurple = Color(0xFF7C3AED);
  static const Color backgroundBlack = Color(0xFF0F0F14);
  static const Color surfaceCard = Color(0xFF1A1A23);
  static const Color primaryText = Color(0xFFF5F5F7);
  static const Color secondaryText = Color(0xFFA1A1AA);
  static const Color accentRed = Color(0xFFEF4444);
  static const Color surfaceElevated = Color(0xFF252530);
  static const Color borderSubtle = Color(0xFF2A2A35);
  static const Color successGreen = Color(0xFF10B981);
  static const Color warningYellow = Color(0xFFF59E0B);

  // Typography
  static const String fontFamily = 'Roboto';
  
  // Spacing (8pt grid system)
  static const double spacing1 = 4.0;
  static const double spacing2 = 8.0;
  static const double spacing3 = 12.0;
  static const double spacing4 = 16.0;
  static const double spacing5 = 20.0;
  static const double spacing6 = 24.0;
  static const double spacing8 = 32.0;
  static const double spacing10 = 40.0;
  static const double spacing12 = 48.0;
  static const double spacing16 = 64.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 20.0;

  // Elevation
  static const double elevationCard = 4.0;
  static const double elevationAppBar = 8.0;

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: fontFamily,
      
      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: primaryPurple,
        secondary: primaryPurple,
        surface: surfaceCard,
        background: backgroundBlack,
        error: accentRed,
        onPrimary: primaryText,
        onSecondary: primaryText,
        onSurface: primaryText,
        onBackground: primaryText,
        onError: primaryText,
        surfaceVariant: surfaceElevated,
        outline: borderSubtle,
      ),

      // Text Theme
      textTheme: _buildTextTheme(),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceCard,
        elevation: elevationAppBar,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: const TextStyle(
          color: primaryText,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: fontFamily,
        ),
        iconTheme: const IconThemeData(
          color: primaryText,
          size: 24,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: elevationCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
        ),
        margin: const EdgeInsets.symmetric(horizontal: spacing4, vertical: spacing2),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: primaryText,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: spacing6, vertical: spacing4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: fontFamily,
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryPurple,
          side: const BorderSide(color: primaryPurple, width: 1),
          padding: const EdgeInsets.symmetric(horizontal: spacing6, vertical: spacing4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMedium),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: fontFamily,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryPurple,
          padding: const EdgeInsets.symmetric(horizontal: spacing4, vertical: spacing3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSmall),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: fontFamily,
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: const BorderSide(color: primaryPurple, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: const BorderSide(color: accentRed, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMedium),
          borderSide: const BorderSide(color: accentRed, width: 2),
        ),
        labelStyle: const TextStyle(
          color: secondaryText,
          fontFamily: fontFamily,
        ),
        hintStyle: const TextStyle(
          color: secondaryText,
          fontFamily: fontFamily,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: spacing4,
          vertical: spacing4,
        ),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: surfaceElevated,
        labelStyle: const TextStyle(
          color: primaryText,
          fontFamily: fontFamily,
        ),
        side: const BorderSide(color: borderSubtle),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
        ),
        padding: const EdgeInsets.symmetric(horizontal: spacing3, vertical: spacing2),
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: borderSubtle,
        thickness: 1,
        space: spacing4,
      ),

      // Icon Theme
      iconTheme: const IconThemeData(
        color: primaryText,
        size: 24,
      ),

      // List Tile Theme
      listTileTheme: const ListTileThemeData(
        iconColor: primaryText,
        textColor: primaryText,
        tileColor: surfaceCard,
        contentPadding: EdgeInsets.symmetric(horizontal: spacing4, vertical: spacing2),
      ),

      // Scaffold Theme
      scaffoldBackgroundColor: backgroundBlack,
    );
  }

  static TextTheme _buildTextTheme() {
    return const TextTheme(
      displayLarge: TextStyle(
        color: primaryText,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        fontFamily: fontFamily,
        height: 1.2,
      ),
      displayMedium: TextStyle(
        color: primaryText,
        fontSize: 28,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.2,
      ),
      displaySmall: TextStyle(
        color: primaryText,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.2,
      ),
      headlineLarge: TextStyle(
        color: primaryText,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.3,
      ),
      headlineMedium: TextStyle(
        color: primaryText,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.3,
      ),
      headlineSmall: TextStyle(
        color: primaryText,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.3,
      ),
      titleLarge: TextStyle(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      titleMedium: TextStyle(
        color: primaryText,
        fontSize: 15,
        fontWeight: FontWeight.w500,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      titleSmall: TextStyle(
        color: primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      bodyLarge: TextStyle(
        color: primaryText,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: fontFamily,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        color: primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: fontFamily,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        color: secondaryText,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      labelLarge: TextStyle(
        color: primaryText,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      labelMedium: TextStyle(
        color: secondaryText,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        fontFamily: fontFamily,
        height: 1.4,
      ),
      labelSmall: TextStyle(
        color: secondaryText,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        fontFamily: fontFamily,
        height: 1.4,
      ),
    );
  }
}
