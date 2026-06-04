import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/enums.dart';
import '../data/match_repository.dart';
import '../basketball/presentation/basketball_score_screen.dart';
import '../cricket/presentation/cricket_score_screen.dart';
import '../football/presentation/football_score_screen.dart';

/// Routes to the correct live score screen by sport.
class LiveScoreScreen extends ConsumerWidget {
  const LiveScoreScreen({super.key, required this.matchId});

  final String matchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: ref.read(matchRepositoryProvider).getById(matchId),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final match = snapshot.data;
        if (match == null) {
          return const Scaffold(
            body: Center(child: Text('Match not found')),
          );
        }
        switch (match.sport) {
          case SportType.cricket:
            return CricketScoreScreen(matchId: matchId);
          case SportType.football:
            return FootballScoreScreen(matchId: matchId);
          case SportType.basketball:
            return BasketballScoreScreen(matchId: matchId);
        }
      },
    );
  }
}
