# ScoreMate 🏆

ScoreMate is a fully offline sports scoring application built with Flutter. It allows users to create teams, manage matches, and track scores for multiple sports without requiring an internet connection.

## Supported Sports

- 🏏 Cricket
- ⚽ Football
- 🏀 Basketball

## Features

- Offline-first architecture
- Team creation and management
- Player management
- Live score tracking
- Match records and history
- Local database storage
- Fast and responsive UI
- Multi-sport support

## Project Status

🚧 **Work In Progress**

### Completed
- Project setup
- Flutter architecture implementation
- Riverpod state management
- Go Router navigation
- Local database integration
- Team management module
- Player management module
- Basic score tracking

### In Development
- Match history improvements
- Player career statistics
- Enhanced scoring workflows
- UI/UX refinements

### Planned Features
- Tournament management
- Advanced player statistics
- Export match reports
- Data backup and restore
- Dark mode
- Analytics dashboard

## Installation

### Clone Repository

```bash
git clone https://github.com/muazali51180/ScoreMate.git
cd ScoreMate
```

### Install Dependencies

```bash
flutter pub get
```

### Generate Required Files

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run Application

```bash
flutter run
```

## Web (Chrome)

Web requires `web/sqlite3.wasm`.

If the file is missing:

```powershell
Invoke-WebRequest -Uri "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-2.4.0/sqlite3.wasm" -OutFile web/sqlite3.wasm
```

Run on Chrome:

```bash
flutter run -d chrome
```

## Technology Stack

- Flutter
- Riverpod
- Go Router
- Hive
- SQLite (sqflite)

## Application Information

- Package Name: `com.scoremate.app`
- Platform: Android & Web
- Mode: Fully Offline

## Project Structure

The project architecture and development constraints are documented in:

```text
.cursorrules
```

## Sounds

Replace placeholder audio files in:

```text
assets/sounds/
```

with actual sound effects such as:

- score_beep.mp3
- wicket.mp3
- goal.mp3
- whistle.mp3

## Author

**Muaz Ali**

GitHub: https://github.com/muazali51180

---

⭐ Contributions, suggestions, and feedback are welcome.
