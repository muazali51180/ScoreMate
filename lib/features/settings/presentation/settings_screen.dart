import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/settings_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/models/enums.dart';

/// App settings: appearance, sound, referee PIN, language, data.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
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
            'Settings',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: scheme.onSurface,
            unselectedLabelColor: scheme.onSurface.withValues(alpha: 0.5),
            indicatorColor: scheme.primary,
            indicatorWeight: 3,
            dividerColor: scheme.outline,
            tabs: const [
              Tab(text: 'Appearance'),
              Tab(text: 'Audio'),
              Tab(text: 'Admin'),
              Tab(text: 'About'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AppearanceTab(),
            _AudioTab(),
            _AdminTab(),
            _AboutTab(),
          ],
        ),
      ),
    );
  }
}

class _AppearanceTab extends ConsumerWidget {
  const _AppearanceTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final themeMode = ref.watch(themeModeProvider);

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      children: [
        _SettingsCard(
          children: [
            _SettingsTile(
              title: 'Theme Style',
              subtitle: 'Choose between light, dark, or system default',
              icon: Icons.palette_rounded,
              trailing: DropdownButton<ThemeMode>(
                value: themeMode,
                underline: const SizedBox(),
                borderRadius: BorderRadius.circular(12),
                items: ThemeMode.values
                    .map((m) => DropdownMenuItem(value: m, child: Text(m.name.toUpperCase())))
                    .toList(),
                onChanged: (m) {
                  if (m != null) {
                    HapticFeedback.lightImpact();
                    ref.read(themeModeProvider.notifier).setThemeMode(m);
                  }
                },
              ),
            ),
            const Divider(height: 1),
            _SettingsTile(
              title: 'Typography Scale',
              subtitle: 'Adjust the overall text size of the application',
              icon: Icons.text_fields_rounded,
              trailing: DropdownButton<double>(
                value: settings.fontScale,
                underline: const SizedBox(),
                borderRadius: BorderRadius.circular(12),
                items: const [
                  DropdownMenuItem(value: 1.0, child: Text('Normal')),
                  DropdownMenuItem(value: 1.15, child: Text('Large')),
                  DropdownMenuItem(value: 1.3, child: Text('Extra Large')),
                ],
                onChanged: (v) {
                  if (v != null) {
                    HapticFeedback.lightImpact();
                    ref.read(settingsProvider.notifier).update(
                          settings.copyWith(fontScale: v),
                        );
                  }
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _SettingsCard(
          children: [
            _SettingsTile(
              title: 'Language',
              subtitle: 'Select the primary application language',
              icon: Icons.language_rounded,
              trailing: DropdownButton<String>(
                value: settings.languageCode,
                underline: const SizedBox(),
                borderRadius: BorderRadius.circular(12),
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'ur', child: Text('اردو')),
                ],
                onChanged: (code) {
                  if (code != null) {
                    HapticFeedback.lightImpact();
                    ref.read(settingsProvider.notifier).update(
                          settings.copyWith(languageCode: code),
                        );
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AudioTab extends ConsumerWidget {
  const _AudioTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      children: [
        _SettingsCard(
          children: [
            SwitchListTile(
              title: const Text('Master Sound', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Enable or disable all app sounds completely'),
              value: settings.masterSoundEnabled,
              activeThumbColor: scheme.primary,
              onChanged: (v) {
                HapticFeedback.lightImpact();
                ref.read(settingsProvider.notifier).update(settings.copyWith(masterSoundEnabled: v));
              },
            ),
            const Divider(height: 1),
            SwitchListTile(
              title: const Text('Score Announcements', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('Play sound effects during point scoring events'),
              value: settings.scoreSoundsEnabled,
              activeThumbColor: scheme.primary,
              onChanged: settings.masterSoundEnabled
                  ? (v) {
                      HapticFeedback.lightImpact();
                      ref.read(settingsProvider.notifier).update(settings.copyWith(scoreSoundsEnabled: v));
                    }
                  : null,
            ),
          ],
        ),
        const SizedBox(height: 24),
        _SettingsCard(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Volume Level', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(
                    'Adjust the volume for sound effects and alerts',
                    style: TextStyle(color: scheme.onSurface.withValues(alpha: 0.6), fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.volume_down_rounded, color: scheme.onSurface),
                      Expanded(
                        child: Slider(
                          value: settings.volume,
                          activeColor: scheme.primary,
                          inactiveColor: scheme.outline,
                          onChanged: settings.masterSoundEnabled
                              ? (v) => ref.read(settingsProvider.notifier).update(
                                    settings.copyWith(volume: v),
                                  )
                              : null,
                        ),
                      ),
                      Icon(Icons.volume_up_rounded, color: scheme.onSurface),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AdminTab extends ConsumerWidget {
  const _AdminTab();

  Future<void> _setPin(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('4-Digit Referee PIN'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: 'Enter 4 digits',
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await ref.read(settingsProvider.notifier).setRefereePin(controller.text);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save PIN'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      children: [
        _SettingsCard(
          children: [
            _SettingsTile(
              title: 'Referee PIN',
              subtitle: 'Restrict access to score adjustments',
              icon: Icons.password_rounded,
              onTap: () => _setPin(context, ref),
              trailing: const Icon(Icons.chevron_right_rounded),
            ),
            const Divider(height: 1),
            _SettingsTile(
              title: 'Auto-lock Screen',
              subtitle: 'Time before the match screen locks automatically',
              icon: Icons.timer_rounded,
              trailing: Text(
                settings.autoLockMinutes == 0 ? 'Never' : '${settings.autoLockMinutes} min',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _SettingsCard(
          children: [
            _SettingsTile(
              title: 'Cricket Match Format',
              subtitle: 'Default format applied to new cricket matches',
              icon: Icons.sports_cricket_rounded,
              trailing: DropdownButton<MatchFormat>(
                value: settings.defaultCricketFormat,
                underline: const SizedBox(),
                borderRadius: BorderRadius.circular(12),
                items: [MatchFormat.t20, MatchFormat.odi, MatchFormat.custom]
                    .map((f) => DropdownMenuItem(value: f, child: Text(f.label)))
                    .toList(),
                onChanged: (f) {
                  if (f != null) {
                    HapticFeedback.lightImpact();
                    ref.read(settingsProvider.notifier).update(
                          settings.copyWith(defaultCricketFormat: f),
                        );
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.onSurface.withValues(alpha: 0.05),
              border: Border.all(color: scheme.outline),
            ),
            child: Icon(Icons.sports_score_rounded, size: 64, color: scheme.primary),
          ),
          const SizedBox(height: 24),
          Text(
            'ScoreMate',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Version 1.0.0',
            style: TextStyle(color: scheme.onSurface.withValues(alpha: 0.6), fontSize: 16),
          ),
          const SizedBox(height: 32),
          const Text('Designed with a premium monochrome aesthetic.'),
          const Text('Built with Flutter.'),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFE0E0E0);
    
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.onSurface),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(subtitle, style: const TextStyle(fontSize: 13)),
      ),
      trailing: trailing,
    );
  }
}
