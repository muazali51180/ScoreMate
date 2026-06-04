import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/theme_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/colors.dart';
import '../providers/dashboard_provider.dart';

/// Main home screen with premium UI and quick actions.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with TickerProviderStateMixin {
  late final AnimationController _heroController;

  @override
  void initState() {
    super.initState();
    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = ref.watch(dashboardProvider);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: scheme.surface.withValues(alpha: 0.8)),
          ),
        ),
        title: Text(
          'ScoreMate',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: scheme.onSurface,
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              ref.read(themeModeProvider.notifier).setThemeMode(
                    isDark ? ThemeMode.light : ThemeMode.dark,
                  );
            },
          ),
          IconButton(
            icon: Icon(Icons.settings_rounded, color: scheme.onSurface),
            onPressed: () {
              HapticFeedback.lightImpact();
              context.push('/settings');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          HapticFeedback.lightImpact();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Voice entry — coming soon'),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: isDark ? 0 : 4,
        icon: const Icon(Icons.mic_rounded),
        label: const Text('Voice'),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(dashboardProvider.notifier).refresh(),
        color: scheme.primary,
        backgroundColor: scheme.surface,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 56 + 24,
            left: 20,
            right: 20,
            bottom: 100,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HeroSection(controller: _heroController),
              const SizedBox(height: 32),
              _ActionGrid(
                onStart: () => context.push('/match/new'),
                onContinue: () {
                  final data = dashboard.valueOrNull;
                  if (data != null && data.inProgressMatches.isNotEmpty) {
                    context.push(
                      '/match/live?matchId=${data.inProgressMatches.first.id}',
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('No match in progress'),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  }
                },
                onTournament: () => context.push('/tournament'),
                onHistory: () => context.push('/history'),
              ),
              const SizedBox(height: 32),
              dashboard.when(
                data: (data) => _StatsRow(stats: data.stats),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Error: $e',
                    style: const TextStyle(color: AppColors.error)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.controller});
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.translate(
                offset: Offset(0, 10.0 * (1.0 - math.sin(controller.value * 6.28).abs())),
                child: Transform.rotate(
                  angle: controller.value * 6.28,
                  child: const Text('🏏', style: TextStyle(fontSize: 56)),
                ),
              ),
              const SizedBox(width: 24),
              Transform.translate(
                offset: Offset(0, 10.0 * (1.0 - math.sin((controller.value + 0.3) * 6.28).abs())),
                child: Transform.rotate(
                  angle: -controller.value * 6.28,
                  child: const Text('⚽', style: TextStyle(fontSize: 56)),
                ),
              ),
              const SizedBox(width: 24),
              Transform.translate(
                offset: Offset(0, 10.0 * (1.0 - math.sin((controller.value + 0.6) * 6.28).abs())),
                child: Transform.rotate(
                  angle: controller.value * 6.28,
                  child: const Text('🏀', style: TextStyle(fontSize: 56)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid({
    required this.onStart,
    required this.onContinue,
    required this.onTournament,
    required this.onHistory,
  });

  final VoidCallback onStart;
  final VoidCallback onContinue;
  final VoidCallback onTournament;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) {
    final items = [
      _ActionItem('New Match', Icons.play_arrow_rounded, onStart),
      _ActionItem('Continue', Icons.replay_rounded, onContinue),
      _ActionItem('Tournament', Icons.emoji_events_rounded, onTournament),
      _ActionItem('History', Icons.history_rounded, onHistory),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _StaggeredActionCard(item: items[index], index: index);
      },
    );
  }
}

class _ActionItem {
  const _ActionItem(this.label, this.icon, this.onTap);
  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

class _StaggeredActionCard extends StatefulWidget {
  const _StaggeredActionCard({required this.item, required this.index});
  final _ActionItem item;
  final int index;

  @override
  State<_StaggeredActionCard> createState() => _StaggeredActionCardState();
}

class _StaggeredActionCardState extends State<_StaggeredActionCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;

  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart));
    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    Future.delayed(Duration(milliseconds: 150 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final gradientStart = isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFFFFFF);
    final gradientEnd = isDark ? const Color(0xFF0A0A0A) : const Color(0xFFF0F0F0);
    final borderColor = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0);

    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: AnimatedScale(
          scale: _isHovered ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [gradientStart, gradientEnd],
              ),
              border: Border.all(color: borderColor, width: 1),
              boxShadow: isDark
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                onTapDown: (_) => setState(() => _isHovered = true),
                onTapUp: (_) => setState(() => _isHovered = false),
                onTapCancel: () => setState(() => _isHovered = false),
                onTap: () {
                  HapticFeedback.lightImpact();
                  widget.item.onTap();
                },
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: scheme.onSurface.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(widget.item.icon, size: 28, color: scheme.onSurface),
                      ),
                      const Spacer(),
                      Text(
                        widget.item.label,
                        style: TextStyle(
                          color: scheme.onSurface,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats});
  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0);
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: borderColor, width: 1),
        color: Theme.of(context).cardTheme.color,
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Expanded(child: _StatChip(label: 'Matches', value: '${stats.totalCompleted}')),
          Container(width: 1, height: 40, color: borderColor),
          Expanded(child: _StatChip(label: 'Live', value: '${stats.totalInProgress}')),
          Container(width: 1, height: 40, color: borderColor),
          Expanded(child: _StatChip(label: 'Last', value: stats.lastCompletedMatch != null ? 'Done' : '—')),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: scheme.onSurface,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: scheme.onSurface.withValues(alpha: 0.5),
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
