import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/colors.dart';
import '../../../shared/models/enums.dart';
import '../providers/dashboard_provider.dart';

/// Offline statistics charts using fl_chart.
class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: dashboard.when(
        data: (data) {
          final stats = data.stats;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      'Total matches',
                      '${stats.totalCompleted}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard('Live now', '${stats.totalInProgress}'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text('Matches by sport',
                  style: Theme.of(context).textTheme.titleMedium),
              SizedBox(
                height: 200,
                child: PieChart(
                  PieChartData(
                    sections: SportType.values.map((sport) {
                      final count = stats.matchesBySport[sport] ?? 0;
                      return PieChartSectionData(
                        value: count.toDouble() + 0.1,
                        title: sport.label,
                        color: AppColors.teamPresets[sport.index],
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('Monthly activity (sample)',
                  style: Theme.of(context).textTheme.titleMedium),
              SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    lineBarsData: [
                      LineChartBarData(
                        spots: List.generate(
                          6,
                          (i) => FlSpot(i.toDouble(), (i + 1) * 2.0),
                        ),
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [
                        BarChartRodData(
                            toY: stats.totalCompleted.toDouble(),
                            color: AppColors.black),
                      ]),
                      BarChartGroupData(x: 1, barRods: [
                        BarChartRodData(
                            toY: stats.totalInProgress.toDouble(),
                            color: AppColors.textSecondaryLight),
                      ]),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                    )),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
