import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'core/database/db_service.dart';
import 'core/database/hive_service.dart';
import 'core/providers/settings_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/sound_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    // Requires web/sqlite3.wasm in the project (see README).
    databaseFactory = databaseFactoryFfiWebNoWebWorker;
  }

  String? startupError;
  try {
    await HiveService.instance.init();
    await DbService.instance.database;
  } catch (e, st) {
    startupError = kIsWeb
        ? 'Database failed to start on web. '
            'Run: dart run sqflite_common_ffi_web:setup\n\n$e'
        : 'Startup failed: $e';
    if (kDebugMode) {
      debugPrint('ScoreMate startup error: $e\n$st');
    }
  }

  runApp(
    ProviderScope(
      child: ScoreMateApp(startupError: startupError),
    ),
  );
}

/// Root ScoreMate application widget.
class ScoreMateApp extends ConsumerStatefulWidget {
  const ScoreMateApp({super.key, this.startupError});

  final String? startupError;

  @override
  ConsumerState<ScoreMateApp> createState() => _ScoreMateAppState();
}

class _ScoreMateAppState extends ConsumerState<ScoreMateApp> {
  @override
  void initState() {
    super.initState();
    if (widget.startupError == null) {
      Future.microtask(() => ref.read(soundServiceProvider).preload());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.startupError != null) {
      return MaterialApp(
        home: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ScoreMate could not start',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(widget.startupError!),
                  const SizedBox(height: 24),
                  const Text(
                    'Tip: For mobile, use Android/iOS. '
                    'For web, ensure web/sqflite_sw.js exists.',
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final themeMode = ref.watch(themeModeProvider);
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(appRouterProvider);

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp.router(
        title: 'ScoreMate',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(fontScale: settings.fontScale),
        darkTheme: AppTheme.dark(fontScale: settings.fontScale),
        themeMode: themeMode,
        locale: Locale(settings.languageCode),
        routerConfig: router,
      ),
    );
  }
}
