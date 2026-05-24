import 'package:flutter/material.dart';

/// Spacing, radius and icon-size tokens for the NEBOSH iDiP design system.
///
/// Use these instead of magic numbers to keep layouts consistent and
/// easy to tweak across the entire app.
class AppSpacing {
  AppSpacing._();

  // ──────────────────────────────────────────────
  // Spacing scale
  // ──────────────────────────────────────────────
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;
  static const double massive = 64;

  // ──────────────────────────────────────────────
  // Border radius scale
  // ──────────────────────────────────────────────
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusXxl = 24;
  static const double radiusFull = 100;

  // ──────────────────────────────────────────────
  // Icon sizes
  // ──────────────────────────────────────────────
  static const double iconSm = 18;
  static const double iconMd = 22;
  static const double iconLg = 28;
  static const double iconXl = 36;

  // ──────────────────────────────────────────────
  // EdgeInsets helpers — uniform padding
  // ──────────────────────────────────────────────
  static const EdgeInsets paddingAllXs = EdgeInsets.all(xs);
  static const EdgeInsets paddingAllSm = EdgeInsets.all(sm);
  static const EdgeInsets paddingAllMd = EdgeInsets.all(md);
  static const EdgeInsets paddingAllLg = EdgeInsets.all(lg);
  static const EdgeInsets paddingAllXl = EdgeInsets.all(xl);
  static const EdgeInsets paddingAllXxl = EdgeInsets.all(xxl);
  static const EdgeInsets paddingAllXxxl = EdgeInsets.all(xxxl);

  // ──────────────────────────────────────────────
  // EdgeInsets helpers — horizontal only
  // ──────────────────────────────────────────────
  static const EdgeInsets paddingHXs = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets paddingHSm = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets paddingHMd = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets paddingHLg = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets paddingHXl = EdgeInsets.symmetric(horizontal: xl);
  static const EdgeInsets paddingHXxl = EdgeInsets.symmetric(horizontal: xxl);
  static const EdgeInsets paddingHXxxl = EdgeInsets.symmetric(horizontal: xxxl);

  // ──────────────────────────────────────────────
  // EdgeInsets helpers — vertical only
  // ──────────────────────────────────────────────
  static const EdgeInsets paddingVXs = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets paddingVSm = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets paddingVMd = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets paddingVLg = EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets paddingVXl = EdgeInsets.symmetric(vertical: xl);
  static const EdgeInsets paddingVXxl = EdgeInsets.symmetric(vertical: xxl);
  static const EdgeInsets paddingVXxxl = EdgeInsets.symmetric(vertical: xxxl);

  // ──────────────────────────────────────────────
  // Common BorderRadius helpers
  // ──────────────────────────────────────────────
  static final BorderRadius borderRadiusSm =
      BorderRadius.circular(radiusSm);
  static final BorderRadius borderRadiusMd =
      BorderRadius.circular(radiusMd);
  static final BorderRadius borderRadiusLg =
      BorderRadius.circular(radiusLg);
  static final BorderRadius borderRadiusXl =
      BorderRadius.circular(radiusXl);
  static final BorderRadius borderRadiusXxl =
      BorderRadius.circular(radiusXxl);
  static final BorderRadius borderRadiusFull =
      BorderRadius.circular(radiusFull);
}
