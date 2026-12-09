import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Palette - Alabaster & Champagne
  static const Color surface = Color(0xFFFCF9F8);
  static const Color surfaceDim = Color(0xFFDCD9D9);
  static const Color surfaceBright = Color(0xFFFCF9F8);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF6F3F2);
  static const Color surfaceContainer = Color(0xFFF0EDED);
  static const Color surfaceContainerHigh = Color(0xFFEAE7E7);
  static const Color surfaceContainerHighest = Color(0xFFE5E2E1);
  
  static const Color onSurface = Color(0xFF1C1B1B);
  static const Color onSurfaceVariant = Color(0xFF4D4635);
  static const Color outline = Color(0xFF7F7663);
  static const Color outlineVariant = Color(0xFFD0C5AF);
  
  // Brand Accents
  static const Color primary = Color(0xFF735C00); // Brand primary
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFD4AF37); // Champagne Gold
  static const Color goldAccent = Color(0xFFD4AF37);
  
  static const Color secondary = Color(0xFF226B47); // Brand secondary
  static const Color emeraldJade = Color(0xFF0D5C3A); // High-intent emerald
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFA9F3C5);
  
  static const Color tertiary = Color(0xFF825342); // Brand tertiary
  static const Color roseGold = Color(0xFFE5A995); // Chasing light accent
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFE1A591);

  static const Color background = Color(0xFFFCF9F8);
  static const Color onBackground = Color(0xFF1C1B1B);
  static const Color error = Color(0xFFBA1A1A);

  // Borders & Roundedness
  static const double radiusSm = 2.0;
  static const double radiusDefault = 4.0;
  static const double radiusMd = 6.0;
  static const double radiusLg = 8.0;
  static const double radiusXl = 12.0;

  // Spacing System (8px Unit Base)
  static const double unit = 8.0;
  static const double gutter = 24.0;
  static const double marginDesktop = 64.0;
  static const double marginMobile = 20.0; // Handled dynamically in code

  // Glassmorphic styling constants
  static const double glassBlur = 30.0;
  static const double glassHoverBlur = 40.0;
  static const double glassOpacity = 0.40;
  static const double glassHoverOpacity = 0.55;

  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        surface: surface,
        onSurface: onSurface,
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        tertiary: tertiary,
        onTertiary: onTertiary,
        error: error,
      ),
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        // Playfair Display Serif styles
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 64.0,
          fontWeight: FontWeight.w600,
          height: 1.1,
          letterSpacing: -0.02,
          color: onSurface,
        ),
        headlineLarge: GoogleFonts.playfairDisplay(
          fontSize: 40.0,
          fontWeight: FontWeight.w500,
          height: 1.2,
          color: onSurface,
        ),
        headlineMedium: GoogleFonts.playfairDisplay(
          fontSize: 24.0,
          fontWeight: FontWeight.w500,
          height: 1.3,
          color: onSurface,
        ),
        // Hanken Grotesk Sans styles
        bodyLarge: GoogleFonts.hankenGrotesk(
          fontSize: 18.0,
          fontWeight: FontWeight.w400,
          height: 1.6,
          color: onSurface,
        ),
        bodyMedium: GoogleFonts.hankenGrotesk(
          fontSize: 16.0,
          fontWeight: FontWeight.w400,
          height: 1.6,
          color: onSurface,
        ),
        labelMedium: GoogleFonts.hankenGrotesk(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          height: 1.0,
          letterSpacing: 1.4, // Equivalent to 0.1em
          color: primary,
        ),
      ),
    );
  }

  // Custom Glassmorphic Box Decoration
  static BoxDecoration glassDecoration({
    required bool isHovered,
    double borderRadius = radiusXl,
  }) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: isHovered ? glassHoverOpacity : glassOpacity),
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: [
        BoxShadow(
          color: goldAccent.withValues(alpha: 0.08),
          blurRadius: 20.0,
          offset: const Offset(0, 4),
        )
      ],
    );
  }
}
