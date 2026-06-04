import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/enums.dart';
import '../providers/tournament_provider.dart';
import 'widgets/tournament_team_picker.dart';

/// Form to create a tournament and auto-generate fixtures.
class CreateTournamentScreen extends ConsumerStatefulWidget {
  const CreateTournamentScreen({super.key});

  @override
  ConsumerState<CreateTournamentScreen> createState() =>
      _CreateTournamentScreenState();
}

class _CreateTournamentScreenState extends ConsumerState<CreateTournamentScreen> {
  final _nameController = TextEditingController();
  SportType _sport = SportType.cricket;
  TournamentFormat _format = TournamentFormat.league;
  final List<String> _teamIds = [];
  int _pointsWin = 2;
  int _pointsDraw = 1;
  final int _pointsLoss = 0;
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canCreate = _nameController.text.trim().isNotEmpty &&
        _teamIds.length >= 3 &&
        !_submitting;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Tournament')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Tournament name',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<SportType>(
            initialValue: _sport,
            decoration: const InputDecoration(
              labelText: 'Sport',
              border: OutlineInputBorder(),
            ),
            items: SportType.values
                .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                .toList(),
            onChanged: (v) {
              if (v == null) return;
              setState(() {
                _sport = v;
                _teamIds.clear();
              });
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<TournamentFormat>(
            initialValue: _format,
            decoration: const InputDecoration(
              labelText: 'Format',
              border: OutlineInputBorder(),
            ),
            items: TournamentFormat.values
                .map((f) => DropdownMenuItem(
                      value: f,
                      child: Text(_formatLabel(f)),
                    ))
                .toList(),
            onChanged: (v) => setState(() => _format = v!),
          ),
          const SizedBox(height: 24),
          TournamentTeamPicker(
            sport: _sport,
            selectedIds: _teamIds,
            onChanged: (ids) => setState(() {
              _teamIds
                ..clear()
                ..addAll(ids);
            }),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  initialValue: '$_pointsWin',
                  decoration: const InputDecoration(
                    labelText: 'Points per win',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => _pointsWin = int.tryParse(v) ?? 2,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  initialValue: '$_pointsDraw',
                  decoration: const InputDecoration(
                    labelText: 'Points per draw',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => _pointsDraw = int.tryParse(v) ?? 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: canCreate ? _create : null,
            child: _submitting
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Create & Generate Fixtures'),
          ),
        ],
      ),
    );
  }

  String _formatLabel(TournamentFormat f) {
    switch (f) {
      case TournamentFormat.league:
        return 'League (round robin)';
      case TournamentFormat.knockout:
        return 'Knockout';
      case TournamentFormat.leagueAndKnockout:
        return 'League + Knockout';
    }
  }

  Future<void> _create() async {
    setState(() => _submitting = true);
    final tournament =
        await ref.read(tournamentActionsProvider.notifier).createTournament(
              name: _nameController.text.trim(),
              sport: _sport,
              format: _format,
              teamIds: _teamIds,
              pointsPerWin: _pointsWin,
              pointsPerDraw: _pointsDraw,
              pointsPerLoss: _pointsLoss,
            );
    if (!mounted) return;
    setState(() => _submitting = false);
    if (tournament != null) {
      context.go('/tournament/${tournament.id}');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not create tournament')),
      );
    }
  }
}
