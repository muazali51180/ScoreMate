# ScoreMate

Fully offline mobile sports scorer (Cricket, Football, Basketball).

## Run

```bash
cd ScoreMate
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Web (Chrome)

Web needs `web/sqlite3.wasm` (included). If missing, download:

```powershell
Invoke-WebRequest -Uri "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-2.4.0/sqlite3.wasm" -OutFile web/sqlite3.wasm
```

Then: `flutter run -d chrome`

If `flutter` fails (Git not on PATH), use the SDK dart directly:

```bash
F:\Spoftware\flutter\bin\cache\dart-sdk\bin\dart.exe run build_runner build --delete-conflicting-outputs
```

## Package

- Android application ID: `com.scoremate.app`
- State: Riverpod
- Navigation: go_router
- Storage: Hive (settings) + sqflite (matches/teams/players)

## Sounds

Replace placeholder files in `assets/sounds/` with real MP3 clips (score_beep, wicket, goal, etc.).

## Structure

See `.cursorrules` for architecture and constraints.
