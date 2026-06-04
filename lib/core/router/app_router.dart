import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/dashboard/presentation/sport_selection_screen.dart';
import '../../features/dashboard/presentation/stats_screen.dart';
import '../../features/history/presentation/match_history_screen.dart';
import '../../features/match/presentation/live_score_screen.dart';
import '../../features/match/presentation/match_setup_screen.dart';
import '../../features/match/presentation/match_summary_screen.dart';
import '../../features/players/presentation/player_management_screen.dart';
import '../../features/players/presentation/team_detail_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/tournament/presentation/create_tournament_screen.dart';
import '../../features/tournament/presentation/tournament_dashboard_screen.dart';
import '../../features/tournament/presentation/tournament_detail_screen.dart';
import '../../shared/models/enums.dart';

/// Global go_router configuration.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/match/new',
        name: 'sportSelection',
        builder: (context, state) => const SportSelectionScreen(),
      ),
      GoRoute(
        path: '/match/setup',
        name: 'matchSetup',
        builder: (context, state) {
          final sportName = state.uri.queryParameters['sport'] ?? 'cricket';
          final sport = SportType.values.byName(sportName);
          final tournamentId = state.uri.queryParameters['tournamentId'];
          final fixtureId = state.uri.queryParameters['fixtureId'];
          return MatchSetupScreen(
            sport: sport,
            tournamentId: tournamentId,
            fixtureId: fixtureId,
          );
        },
      ),
      GoRoute(
        path: '/match/live',
        name: 'liveScore',
        builder: (context, state) {
          final matchId = state.uri.queryParameters['matchId'] ?? '';
          return LiveScoreScreen(matchId: matchId);
        },
      ),
      GoRoute(
        path: '/match/summary',
        name: 'matchSummary',
        builder: (context, state) {
          final matchId = state.uri.queryParameters['matchId'] ?? '';
          return MatchSummaryScreen(matchId: matchId);
        },
      ),
      GoRoute(
        path: '/tournament',
        name: 'tournament',
        builder: (context, state) => const TournamentDashboardScreen(),
        routes: [
          GoRoute(
            path: 'create',
            name: 'createTournament',
            builder: (context, state) => const CreateTournamentScreen(),
          ),
          GoRoute(
            path: ':id',
            name: 'tournamentDetail',
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return TournamentDetailScreen(tournamentId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const MatchHistoryScreen(),
      ),
      GoRoute(
        path: '/players',
        name: 'players',
        builder: (context, state) => const PlayerManagementScreen(),
        routes: [
          GoRoute(
            path: 'team/:teamId',
            name: 'teamDetail',
            builder: (context, state) {
              final teamId = state.pathParameters['teamId'] ?? '';
              return TeamDetailScreen(teamId: teamId);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/stats',
        name: 'stats',
        builder: (context, state) => const StatsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Route not found: ${state.uri}')),
    ),
  );
});
