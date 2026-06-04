import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/hive_service.dart';
import '../../shared/models/enums.dart';

/// App-wide settings persisted in Hive.
class AppSettings {
  const AppSettings({
    this.masterSoundEnabled = true,
    this.scoreSoundsEnabled = true,
    this.alertSoundsEnabled = true,
    this.buzzerEnabled = true,
    this.volume = 1.0,
    this.fontScale = 1.0,
    this.languageCode = 'en',
    this.autoLockMinutes = 0,
    this.defaultCricketFormat = MatchFormat.t20,
    this.defaultFootballFormat = MatchFormat.elevenASide,
    this.autoSaveInterval = 'ball',
    this.refereePinHash,
  });

  final bool masterSoundEnabled;
  final bool scoreSoundsEnabled;
  final bool alertSoundsEnabled;
  final bool buzzerEnabled;
  final double volume;
  final double fontScale;
  final String languageCode;
  final int autoLockMinutes;
  final MatchFormat defaultCricketFormat;
  final MatchFormat defaultFootballFormat;
  final String autoSaveInterval;
  final String? refereePinHash;

  AppSettings copyWith({
    bool? masterSoundEnabled,
    bool? scoreSoundsEnabled,
    bool? alertSoundsEnabled,
    bool? buzzerEnabled,
    double? volume,
    double? fontScale,
    String? languageCode,
    int? autoLockMinutes,
    MatchFormat? defaultCricketFormat,
    MatchFormat? defaultFootballFormat,
    String? autoSaveInterval,
    String? refereePinHash,
  }) {
    return AppSettings(
      masterSoundEnabled: masterSoundEnabled ?? this.masterSoundEnabled,
      scoreSoundsEnabled: scoreSoundsEnabled ?? this.scoreSoundsEnabled,
      alertSoundsEnabled: alertSoundsEnabled ?? this.alertSoundsEnabled,
      buzzerEnabled: buzzerEnabled ?? this.buzzerEnabled,
      volume: volume ?? this.volume,
      fontScale: fontScale ?? this.fontScale,
      languageCode: languageCode ?? this.languageCode,
      autoLockMinutes: autoLockMinutes ?? this.autoLockMinutes,
      defaultCricketFormat: defaultCricketFormat ?? this.defaultCricketFormat,
      defaultFootballFormat:
          defaultFootballFormat ?? this.defaultFootballFormat,
      autoSaveInterval: autoSaveInterval ?? this.autoSaveInterval,
      refereePinHash: refereePinHash ?? this.refereePinHash,
    );
  }
}

/// Manages all user settings stored in Hive.
class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(const AppSettings()) {
    _load();
  }

  final _box = HiveService.instance.settings;

  void _load() {
    state = AppSettings(
      masterSoundEnabled: _box.get('master_sound', defaultValue: true) as bool,
      scoreSoundsEnabled: _box.get('score_sounds', defaultValue: true) as bool,
      alertSoundsEnabled: _box.get('alert_sounds', defaultValue: true) as bool,
      buzzerEnabled: _box.get('buzzer', defaultValue: true) as bool,
      volume: (_box.get('volume', defaultValue: 1.0) as num).toDouble(),
      fontScale: (_box.get('font_scale', defaultValue: 1.0) as num).toDouble(),
      languageCode: _box.get('language', defaultValue: 'en') as String,
      autoLockMinutes: _box.get('auto_lock', defaultValue: 0) as int,
      defaultCricketFormat: MatchFormat.values[
          _box.get('default_cricket_format', defaultValue: 0) as int],
      defaultFootballFormat: MatchFormat.values[
          _box.get('default_football_format', defaultValue: 6) as int],
      autoSaveInterval:
          _box.get('auto_save_interval', defaultValue: 'ball') as String,
      refereePinHash: _box.get('referee_pin_hash') as String?,
    );
  }

  Future<void> update(AppSettings settings) async {
    state = settings;
    await _box.put('master_sound', settings.masterSoundEnabled);
    await _box.put('score_sounds', settings.scoreSoundsEnabled);
    await _box.put('alert_sounds', settings.alertSoundsEnabled);
    await _box.put('buzzer', settings.buzzerEnabled);
    await _box.put('volume', settings.volume);
    await _box.put('font_scale', settings.fontScale);
    await _box.put('language', settings.languageCode);
    await _box.put('auto_lock', settings.autoLockMinutes);
    await _box.put(
      'default_cricket_format',
      settings.defaultCricketFormat.index,
    );
    await _box.put(
      'default_football_format',
      settings.defaultFootballFormat.index,
    );
    await _box.put('auto_save_interval', settings.autoSaveInterval);
    if (settings.refereePinHash != null) {
      await _box.put('referee_pin_hash', settings.refereePinHash);
    }
  }

  /// Hashes and stores a 4-digit referee PIN.
  Future<void> setRefereePin(String pin) async {
    final hash = sha256.convert(pin.codeUnits).toString();
    await update(state.copyWith(refereePinHash: hash));
  }

  /// Verifies a PIN against the stored hash.
  bool verifyPin(String pin) {
    final hash = state.refereePinHash;
    if (hash == null) return true;
    return sha256.convert(pin.codeUnits).toString() == hash;
  }
}

/// Global settings provider.
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettings>(
  (ref) => SettingsNotifier(),
);
