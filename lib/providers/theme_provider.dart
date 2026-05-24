import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:nebosh_idip/core/constants/app_constants.dart';

/// Manages the app's theme mode (light / dark / system).
///
/// Persists the user's choice in Hive so it survives app restarts.
class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(_initialThemeMode());

  static const String _key = 'themeMode';

  /// Read the stored value once at startup.
  static ThemeMode _initialThemeMode() {
    final box = Hive.box(AppConstants.hiveBoxSettings);
    final stored = box.get(_key, defaultValue: 'system') as String;
    return _fromString(stored);
  }

  /// Cycle or set the theme mode.
  void setThemeMode(ThemeMode mode) {
    state = mode;
    Hive.box(AppConstants.hiveBoxSettings).put(_key, _toString(mode));
  }

  /// Toggle between light ↔ dark (skips system).
  void toggle() {
    setThemeMode(
      state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  // Helpers ───────────────────────────────────────
  static ThemeMode _fromString(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _toString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

/// Global provider for the current [ThemeMode].
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>(
  (ref) => ThemeNotifier(),
);
