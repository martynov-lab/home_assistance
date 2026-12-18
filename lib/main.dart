import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:home_assistance/app.dart';
import 'package:home_assistance/di/connection_providers.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  // Read the stored theme and address before the first frame.
  final themeController = await ThemeController.restored();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      themeControllerProvider.overrideWithValue(themeController),
    ],
  );
  await container.read(deviceAddressServiceProvider).load();
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const HomeAssistanceApp(),
    ),
  );
}
