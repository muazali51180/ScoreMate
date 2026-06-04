import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:scoremate/features/match/data/match_repository.dart';
import 'package:scoremate/shared/models/enums.dart';
import 'package:scoremate/shared/models/match.dart';

/// Aggregate stats shown on the dashboard.
class DashboardStats {
  const DashboardStats({
    required this.totalCompleted,
    required this.totalInProgress,
    required this.matchesBySport,
    this.lastCompletedMatch,
  });

  final int totalCompleted;
  final int totalInProgress;
  final Map<SportType, int> matchesBySport;
  final GameMatch? lastCompletedMatch;
}

/// Dashboard payload: recent matches, live matches, and totals.
class DashboardData {
  const DashboardData({
    required this.recentMatches,
    required this.inProgressMatches,
    required this.stats,
  });

  final List<GameMatch> recentMatches;
  final List<GameMatch> inProgressMatches;
  final DashboardStats stats;
}

/// Loads dashboard data from [matchRepositoryProvider].
class DashboardNotifier extends AsyncNotifier<DashboardData> {
  @override
  Future<DashboardData> build() async {
    final repo = ref.read(matchRepositoryProvider);
    final recent = await repo.getRecent(limit: 5);
    final inProgress = await repo.getInProgress();
    final completedCount = await repo.countCompleted();
    final all = await repo.getAll();

    final bySport = <SportType, int>{
      for (final sport in SportType.values) sport: 0,
    };
    for (final match in all) {
      bySport[match.sport] = (bySport[match.sport] ?? 0) + 1;
    }

    GameMatch? lastCompleted;
    for (final match in all) {
      if (match.status == MatchStatus.completed) {
        lastCompleted = match;
        break;
      }
    }

    return DashboardData(
      recentMatches: recent,
      inProgressMatches: inProgress,
      stats: DashboardStats(
        totalCompleted: completedCount,
        totalInProgress: inProgress.length,
        matchesBySport: bySport,
        lastCompletedMatch: lastCompleted,
      ),
    );
  }

  /// Reloads dashboard data from the database.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }
}

/// Dashboard state provider.
final dashboardProvider =
    AsyncNotifierProvider<DashboardNotifier, DashboardData>(
  DashboardNotifier.new,
);
