import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/hive_service.dart';

const _themeModeKey = 'theme_mode';

/// Persists and exposes [ThemeMode] from Hive.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _load();
  }

  void _load() {
    final stored = HiveService.instance.settings.get(_themeModeKey) as String?;
    if (stored != null) {
      state = ThemeMode.values.firstWhere(
        (m) => m.name == stored,
        orElse: () => ThemeMode.system,
      );
    }
  }

  /// Updates theme mode and persists to Hive.
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await HiveService.instance.settings.put(_themeModeKey, mode.name);
  }
}

/// Global theme mode provider.
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(),
);
