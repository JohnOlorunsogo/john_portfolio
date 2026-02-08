import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Nebula Node theme configuration.
/// Deep Space Blue meeting Neon Cyan and Server Status Green.
class AppTheme {
  AppTheme._();

  // Core Colors
  static const deepSpaceBlue = Color(0xFF0B0D17);
  static const deeperSpace = Color(0xFF050709);
  static const neonCyan = Color(0xFF00F0FF);
  static const serverGreen = Color(0xFF00FF94);
  static const warningOrange = Color(0xFFFF9500);
  static const goldPrize = Color(0xFFFFD700);

  // Surface Colors
  static const surfaceLight = Color(0xFF1A1D2E);
  static const surfaceMedium = Color(0xFF12141F);
  static const cardBorder = Color(0xFF2A2D3E);

  // Text Colors
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFB0B3C5);
  static const textMuted = Color(0xFF6B6E80);

  // Gradient Definitions
  static const primaryGradient = LinearGradient(
    colors: [neonCyan, serverGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const cardGlassGradient = LinearGradient(
    colors: [Color(0x1AFFFFFF), Color(0x0AFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const cyanGlowGradient = LinearGradient(
    colors: [Color(0x4000F0FF), Color(0x0000F0FF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const greenGlowGradient = LinearGradient(
    colors: [Color(0x4000FF94), Color(0x0000FF94)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Typography
  static TextTheme get textTheme {
    return TextTheme(
      // Orbitron for headers - futuristic tech feel
      displayLarge: GoogleFonts.orbitron(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
        color: textPrimary,
      ),
      displayMedium: GoogleFonts.orbitron(
        fontSize: 48,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.5,
        color: textPrimary,
      ),
      displaySmall: GoogleFonts.orbitron(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
        color: textPrimary,
      ),
      headlineLarge: GoogleFonts.orbitron(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: textPrimary,
      ),
      headlineMedium: GoogleFonts.orbitron(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: textPrimary,
      ),
      headlineSmall: GoogleFonts.orbitron(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: textPrimary,
      ),
      // Inter for body text - clean readability
      titleLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        height: 1.6,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMuted,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: neonCyan,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
        color: textSecondary,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
        color: textMuted,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: deepSpaceBlue,
      primaryColor: neonCyan,
      colorScheme: const ColorScheme.dark(
        primary: neonCyan,
        secondary: serverGreen,
        surface: surfaceLight,
        error: warningOrange,
        onPrimary: deepSpaceBlue,
        onSecondary: deepSpaceBlue,
        onSurface: textPrimary,
        onError: textPrimary,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceMedium,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: neonCyan, width: 2),
        ),
        hintStyle: GoogleFonts.inter(color: textMuted),
        labelStyle: GoogleFonts.inter(color: textSecondary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonCyan,
          foregroundColor: deepSpaceBlue,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            letterSpacing: 1.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: neonCyan,
          side: const BorderSide(color: neonCyan),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: neonCyan, size: 24),
      dividerTheme: const DividerThemeData(color: cardBorder, thickness: 1),
    );
  }

  // Spacing constants
  static const double spacingXS = 4;
  static const double spacingS = 8;
  static const double spacingM = 16;
  static const double spacingL = 24;
  static const double spacingXL = 32;
  static const double spacingXXL = 48;
  static const double spacingHuge = 64;
  static const double spacingMassive = 96;

  // Border radius
  static const double radiusS = 8;
  static const double radiusM = 12;
  static const double radiusL = 16;
  static const double radiusXL = 24;
  static const double radiusRound = 100;

  // Shadows
  static List<BoxShadow> get cyanGlow => [
    BoxShadow(
      color: neonCyan.withValues(alpha: 0.3),
      blurRadius: 20,
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> get greenGlow => [
    BoxShadow(
      color: serverGreen.withValues(alpha: 0.3),
      blurRadius: 20,
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> get goldGlow => [
    BoxShadow(
      color: goldPrize.withValues(alpha: 0.4),
      blurRadius: 30,
      spreadRadius: 5,
    ),
  ];

  static List<BoxShadow> get subtleElevation => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.3),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
  ];
}

// Extension for responsive breakpoints
extension ResponsiveContext on BuildContext {
  bool get isMobile => MediaQuery.of(this).size.width < 768;
  bool get isTablet =>
      MediaQuery.of(this).size.width >= 768 &&
      MediaQuery.of(this).size.width < 1200;
  bool get isDesktop => MediaQuery.of(this).size.width >= 1200;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  EdgeInsets get horizontalPadding => EdgeInsets.symmetric(
    horizontal: isMobile
        ? 20
        : isTablet
        ? 40
        : 80,
  );
}
