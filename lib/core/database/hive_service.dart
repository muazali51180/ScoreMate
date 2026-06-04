import 'package:hive_flutter/hive_flutter.dart';

import '../../shared/models/enums.dart';

/// Hive initialization and box registration for settings/preferences.
class HiveService {
  HiveService._();
  static final HiveService instance = HiveService._();

  static const String settingsBox = 'settings';
  static const String preferencesBox = 'preferences';

  bool _initialized = false;

  /// Whether Hive has been initialized.
  bool get isInitialized => _initialized;

  /// Initializes Hive and registers all type adapters.
  Future<void> init() async {
    if (_initialized) return;
    await Hive.initFlutter();
    _registerAdapters();
    await Hive.openBox<dynamic>(settingsBox);
    await Hive.openBox<dynamic>(preferencesBox);
    _initialized = true;
  }

  void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(SportTypeAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(MatchFormatAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(MatchStatusAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(TossDecisionAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(MatchEventTypeAdapter());
    }
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(TournamentFormatAdapter());
    }
    if (!Hive.isAdapterRegistered(6)) {
      Hive.registerAdapter(FixtureStatusAdapter());
    }
    if (!Hive.isAdapterRegistered(7)) {
      Hive.registerAdapter(TournamentStatusAdapter());
    }
  }

  /// Settings box for theme, sound, PIN, language.
  Box<dynamic> get settings => Hive.box<dynamic>(settingsBox);

  /// General preferences box.
  Box<dynamic> get preferences => Hive.box<dynamic>(preferencesBox);
}
