import 'package:intl/intl.dart';

/// Date and time formatting helpers.
abstract final class Formatters {
  static final DateFormat dateShort = DateFormat('dd MMM yyyy');
  static final DateFormat dateTime = DateFormat('dd MMM yyyy, HH:mm');

  /// Formats seconds as MM:SS.
  static String formatDuration(int totalSeconds) {
    final m = totalSeconds ~/ 60;
    final s = totalSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  /// Formats cricket overs as e.g. 18.2
  static String formatOvers(int overs, int balls) {
    return '$overs.$balls';
  }

  /// Strike rate from runs and balls.
  static double strikeRate(int runs, int balls) {
    if (balls == 0) return 0;
    return (runs / balls) * 100;
  }
}
