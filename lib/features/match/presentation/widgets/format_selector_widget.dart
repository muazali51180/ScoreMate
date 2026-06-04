// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../../../shared/models/enums.dart';

/// Step 1: pick match format for the selected sport.
class FormatSelectorWidget extends StatelessWidget {
  const FormatSelectorWidget({
    super.key,
    required this.sport,
    required this.selected,
    required this.onSelected,
    this.customOvers,
    this.onCustomOversChanged,
  });

  final SportType sport;
  final MatchFormat? selected;
  final ValueChanged<MatchFormat> onSelected;
  final int? customOvers;
  final ValueChanged<int>? onCustomOversChanged;

  List<MatchFormat> get _formats {
    switch (sport) {
      case SportType.cricket:
        return [
          MatchFormat.t20,
          MatchFormat.odi,
          MatchFormat.test,
          MatchFormat.custom,
        ];
      case SportType.football:
        return [
          MatchFormat.fiveASide,
          MatchFormat.sevenASide,
          MatchFormat.elevenASide,
        ];
      case SportType.basketball:
        return [
          MatchFormat.nba,
          MatchFormat.fiba,
          MatchFormat.customBasketball,
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Select Format',
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        ..._formats.map((f) {
          return RadioListTile<MatchFormat>(
            title: Text(f.label),
            value: f,
            groupValue: selected,
            activeColor: Theme.of(context).colorScheme.primary,
            onChanged: (v) {
              if (v != null) onSelected(v);
            },
          );
        }),
        if (selected == MatchFormat.custom && onCustomOversChanged != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Custom overs',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                final n = int.tryParse(v);
                if (n != null) onCustomOversChanged!(n);
              },
            ),
          ),
      ],
    );
  }
}
