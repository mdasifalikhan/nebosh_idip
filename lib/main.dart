import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:nebosh_idip/core/constants/app_constants.dart';
import 'package:nebosh_idip/app.dart';

/// Application entry point.
///
/// Initialises Hive local storage and wraps the app in a Riverpod
/// [ProviderScope] so every widget tree node can access providers.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Hive for on-device persistence.
  await Hive.initFlutter();

  // Open the boxes the app needs at startup.
  await Future.wait([
    Hive.openBox(AppConstants.hiveBoxBookmarks),
    Hive.openBox(AppConstants.hiveBoxProgress),
    Hive.openBox(AppConstants.hiveBoxSettings),
  ]);

  runApp(
    const ProviderScope(
      child: NeboshApp(),
    ),
  );
}
