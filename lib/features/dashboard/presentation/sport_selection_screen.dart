import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/models/enums.dart';

/// Grid of sports to start a new match.
class SportSelectionScreen extends StatelessWidget {
  const SportSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Sport'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          children: [
            _SportCard(
              emoji: '🏏',
              name: 'Cricket',
              supported: true,
              onTap: () => _goSetup(context, SportType.cricket),
            ),
            _SportCard(
              emoji: '⚽',
              name: 'Football',
              supported: true,
              onTap: () => _goSetup(context, SportType.football),
            ),
            _SportCard(
              emoji: '🏀',
              name: 'Basketball',
              supported: true,
              onTap: () => _goSetup(context, SportType.basketball),
            ),
            const _SportCard(
              emoji: '🏐',
              name: 'Volleyball',
              supported: false,
            ),
            const _SportCard(
              emoji: '🏸',
              name: 'Badminton',
              supported: false,
            ),
            const _SportCard(
              emoji: '🎾',
              name: 'Tennis',
              supported: false,
            ),
          ],
        ),
      ),
    );
  }

  void _goSetup(BuildContext context, SportType sport) {
    HapticFeedback.lightImpact();
    context.push('/match/setup?sport=${sport.name}');
  }
}

class _SportCard extends StatelessWidget {
  const _SportCard({
    required this.emoji,
    required this.name,
    required this.supported,
    this.onTap,
  });

  final String emoji;
  final String name;
  final bool supported;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: supported ? 1 : 0.45,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          onTap: supported ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 40)),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: supported
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outline,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    supported ? 'Supported' : 'Coming soon',
                    style: TextStyle(
                      color: supported
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.onSurface,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
