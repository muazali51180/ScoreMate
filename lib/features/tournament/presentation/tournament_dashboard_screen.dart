import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/enums.dart';
import '../providers/tournament_provider.dart';

/// Lists active and completed tournaments.
class TournamentDashboardScreen extends ConsumerWidget {
  const TournamentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tournaments = ref.watch(tournamentsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tournaments')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tournament/create'),
        child: const Icon(Icons.add),
      ),
      body: tournaments.when(
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text('No tournaments yet.'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final t = list[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(t.name),
                  subtitle: Text(
                    '${t.sport.label} · ${t.format.name} · ${t.teams.length} teams · ${t.status.name}',
                  ),
                  onTap: () => context.push('/tournament/${t.id}'),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
      ),
    );
  }
}
