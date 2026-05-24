import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:nebosh_idip/core/constants/app_constants.dart';
import 'package:nebosh_idip/core/theme/app_theme.dart';
import 'package:nebosh_idip/core/router/app_router.dart';
import 'package:nebosh_idip/providers/theme_provider.dart';

/// Root application widget.
///
/// Watches the [themeProvider] so the entire widget tree rebuilds
/// when the user toggles between light and dark mode.
class NeboshApp extends ConsumerWidget {
  const NeboshApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // Theming
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: themeMode,

      // Routing
      routerConfig: AppRouter.router,
    );
  }
}
