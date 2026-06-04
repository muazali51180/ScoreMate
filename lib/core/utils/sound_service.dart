import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_provider.dart';

/// Offline sound alerts using bundled assets.
class SoundService {
  SoundService(this._readSettings);

  final AppSettings Function() _readSettings;

  final AudioPlayer _player = AudioPlayer();
  final Map<String, Source> _cache = {};
  bool _preloaded = false;

  static const _score = 'sounds/score_beep.mp3';
  static const _wicket = 'sounds/wicket.mp3';
  static const _goal = 'sounds/goal.mp3';
  static const _threePointer = 'sounds/three_pointer.mp3';
  static const _foul = 'sounds/foul_whistle.mp3';
  static const _halftime = 'sounds/halftime_whistle.mp3';
  static const _matchEnd = 'sounds/match_end.mp3';
  static const _card = 'sounds/card_yellow.mp3';

  /// Pre-loads all sound assets for zero-latency playback.
  Future<void> preload() async {
    if (_preloaded) return;
    for (final path in [
      _score,
      _wicket,
      _goal,
      _threePointer,
      _foul,
      _halftime,
      _matchEnd,
      _card,
    ]) {
      _cache[path] = AssetSource(path);
    }
    _preloaded = true;
  }

  bool get _canPlay => _readSettings().masterSoundEnabled;

  Future<void> _playSound(String path, {bool alert = false}) async {
    if (!_canPlay) return;
    final settings = _readSettings();
    if (alert && !settings.alertSoundsEnabled) return;
    if (!alert && !settings.scoreSoundsEnabled) return;
    try {
      await _player.setVolume(settings.volume);
      await _player.play(_cache[path] ?? AssetSource(path));
    } catch (e) {
      debugPrint('Sound play failed: $e');
    }
  }

  Future<void> playScore() => _playSound(_score);
  Future<void> playWicket() => _playSound(_wicket, alert: true);
  Future<void> playGoal() => _playSound(_goal, alert: true);
  Future<void> playThreePointer() => _playSound(_threePointer);
  Future<void> playFoul() => _playSound(_foul, alert: true);
  Future<void> playHalftime() => _playSound(_halftime, alert: true);
  Future<void> playMatchEnd() => _playSound(_matchEnd, alert: true);
  Future<void> playCard() => _playSound(_card, alert: true);

  Future<void> dispose() async {
    await _player.dispose();
  }
}

/// Provider for [SoundService].
final soundServiceProvider = Provider<SoundService>((ref) {
  final service = SoundService(() => ref.read(settingsProvider));
  ref.onDispose(service.dispose);
  return service;
});
