import 'package:flutter/material.dart';

/// Premium color palette for the NEBOSH iDiP app.
///
/// Provides a cohesive set of colors for both light and dark themes,
/// including gradient pairs, glassmorphism overlays, and semantic colors.
class AppColors {
  AppColors._();

  // ──────────────────────────────────────────────
  // Brand / Primary
  // ──────────────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF8B83FF);
  static const Color primaryDark = Color(0xFF4A42DB);

  // ──────────────────────────────────────────────
  // Secondary & Accent
  // ──────────────────────────────────────────────
  static const Color secondary = Color(0xFFFF6B9D);
  static const Color secondaryLight = Color(0xFFFF8FB8);
  static const Color accent = Color(0xFF00D4AA);
  static const Color accentDark = Color(0xFF00B894);
  static const Color accentGold = Color(0xFFFFB74D);
  static const Color accentGoldLight = Color(0xFFFFCC80);

  // ──────────────────────────────────────────────
  // Dark theme surfaces
  // ──────────────────────────────────────────────
  static const Color scaffoldDark = Color(0xFF0A0E21);
  static const Color surfaceDark = Color(0xFF1A1F38);
  static const Color cardDark = Color(0xFF1E2545);
  static const Color cardDarkElevated = Color(0xFF252C52);
  static const Color dividerDark = Color(0xFF2A3158);

  // ──────────────────────────────────────────────
  // Light theme surfaces
  // ──────────────────────────────────────────────
  static const Color scaffoldLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardLightElevated = Color(0xFFF8F9FC);
  static const Color dividerLight = Color(0xFFE8ECF4);

  // ──────────────────────────────────────────────
  // Text colors – Dark theme
  // ──────────────────────────────────────────────
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB0B8D1);
  static const Color textTertiaryDark = Color(0xFF6B7394);
  static const Color textDisabledDark = Color(0xFF4A5178);

  // ──────────────────────────────────────────────
  // Text colors – Light theme
  // ──────────────────────────────────────────────
  static const Color textPrimaryLight = Color(0xFF1A1F38);
  static const Color textSecondaryLight = Color(0xFF6B7394);
  static const Color textTertiaryLight = Color(0xFF9AA3C0);
  static const Color textDisabledLight = Color(0xFFB8C0D8);

  // ──────────────────────────────────────────────
  // Semantic / Status
  // ──────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF81C784);
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color error = Color(0xFFF44336);
  static const Color errorLight = Color(0xFFE57373);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFF64B5F6);

  // ──────────────────────────────────────────────
  // Glassmorphism overlays
  // ──────────────────────────────────────────────
  static Color glassWhite = Colors.white.withValues(alpha: 0.08);
  static Color glassWhiteLight = Colors.white.withValues(alpha: 0.12);
  static Color glassWhiteMedium = Colors.white.withValues(alpha: 0.18);
  static Color glassBorder = Colors.white.withValues(alpha: 0.15);
  static Color glassBorderLight = Colors.white.withValues(alpha: 0.25);
  static Color glassDark = Colors.black.withValues(alpha: 0.2);
  static Color glassDarkMedium = Colors.black.withValues(alpha: 0.35);
  static Color glassOverlay = Colors.black.withValues(alpha: 0.45);

  // ──────────────────────────────────────────────
  // Gradient pairs
  // ──────────────────────────────────────────────

  /// Main brand gradient (indigo → light indigo).
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  /// Rose-pink accent gradient.
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryLight],
  );

  /// Teal-mint gradient.
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFF00E5C2)],
  );

  /// Gold/amber warm gradient.
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentGold, accentGoldLight],
  );

  /// Dark card background gradient.
  static const LinearGradient cardDarkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cardDark, cardDarkElevated],
  );

  /// Subtle hero gradient for dark backgrounds.
  static const LinearGradient heroDarkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF141833),
      scaffoldDark,
    ],
  );

  /// Feature card multi-color gradients
  static const LinearGradient featureGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
  );

  static const LinearGradient featureGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B9D), Color(0xFFFFC371)],
  );

  static const LinearGradient featureGradient3 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00D4AA), Color(0xFF48C6EF)],
  );

  static const LinearGradient featureGradient4 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFB74D), Color(0xFFFF6B9D)],
  );
}
