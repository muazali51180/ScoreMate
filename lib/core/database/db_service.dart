import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// SQLite database service for relational match data.
class DbService {
  DbService._();
  static final DbService instance = DbService._();

  Database? _db;

  static const String _dbName = 'scoremate.db';
  static const int _dbVersion = 1;

  /// Opens or returns the singleton database.
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    if (kIsWeb) {
      // No shared worker — only needs web/sqlite3.wasm (not sqflite_sw.js).
      databaseFactory = databaseFactoryFfiWebNoWebWorker;
    }
    final path = kIsWeb
        ? _dbName
        : join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE teams (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        color_hex TEXT NOT NULL,
        sport TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE players (
        id TEXT PRIMARY KEY,
        team_id TEXT NOT NULL,
        name TEXT NOT NULL,
        jersey_number INTEGER NOT NULL,
        position TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (team_id) REFERENCES teams(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE matches (
        id TEXT PRIMARY KEY,
        sport TEXT NOT NULL,
        format TEXT NOT NULL,
        team1_id TEXT NOT NULL,
        team2_id TEXT NOT NULL,
        status TEXT NOT NULL,
        winner_id TEXT,
        toss_winner_id TEXT,
        toss_dec TEXT,
        started_at TEXT,
        completed_at TEXT,
        notes TEXT,
        custom_overs INTEGER,
        FOREIGN KEY (team1_id) REFERENCES teams(id),
        FOREIGN KEY (team2_id) REFERENCES teams(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE match_events (
        id TEXT PRIMARY KEY,
        match_id TEXT NOT NULL,
        player_id TEXT,
        team_id TEXT,
        event_type TEXT NOT NULL,
        value INTEGER NOT NULL DEFAULT 0,
        timestamp TEXT NOT NULL,
        is_undone INTEGER NOT NULL DEFAULT 0,
        metadata TEXT,
        FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE cricket_innings (
        id TEXT PRIMARY KEY,
        match_id TEXT NOT NULL,
        batting_team_id TEXT NOT NULL,
        innings_number INTEGER NOT NULL,
        total_runs INTEGER NOT NULL DEFAULT 0,
        wickets INTEGER NOT NULL DEFAULT 0,
        overs INTEGER NOT NULL DEFAULT 0,
        balls INTEGER NOT NULL DEFAULT 0,
        extras_json TEXT NOT NULL,
        partnerships_json TEXT NOT NULL,
        fall_of_wickets_json TEXT NOT NULL,
        FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE football_match_data (
        match_id TEXT PRIMARY KEY,
        team1_goals INTEGER NOT NULL DEFAULT 0,
        team2_goals INTEGER NOT NULL DEFAULT 0,
        team1_cards_json TEXT NOT NULL,
        team2_cards_json TEXT NOT NULL,
        substitutions_json TEXT NOT NULL,
        stoppage_time1 INTEGER NOT NULL DEFAULT 0,
        stoppage_time2 INTEGER NOT NULL DEFAULT 0,
        current_half INTEGER NOT NULL DEFAULT 1,
        elapsed_seconds INTEGER NOT NULL DEFAULT 0,
        is_paused INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE basketball_match_data (
        match_id TEXT PRIMARY KEY,
        quarters_json TEXT NOT NULL,
        team1_fouls INTEGER NOT NULL DEFAULT 0,
        team2_fouls INTEGER NOT NULL DEFAULT 0,
        team1_timeouts INTEGER NOT NULL DEFAULT 3,
        team2_timeouts INTEGER NOT NULL DEFAULT 3,
        current_quarter INTEGER NOT NULL DEFAULT 1,
        quarter_elapsed_seconds INTEGER NOT NULL DEFAULT 0,
        is_paused INTEGER NOT NULL DEFAULT 0,
        team1_total INTEGER NOT NULL DEFAULT 0,
        team2_total INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE tournaments (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        sport TEXT NOT NULL,
        format TEXT NOT NULL,
        status TEXT NOT NULL,
        teams_json TEXT NOT NULL,
        created_at TEXT NOT NULL,
        points_per_win INTEGER NOT NULL DEFAULT 2,
        points_per_draw INTEGER NOT NULL DEFAULT 1,
        points_per_loss INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE fixtures (
        id TEXT PRIMARY KEY,
        tournament_id TEXT NOT NULL,
        team1_id TEXT NOT NULL,
        team2_id TEXT NOT NULL,
        match_id TEXT,
        round INTEGER NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY (tournament_id) REFERENCES tournaments(id) ON DELETE CASCADE
      )
    ''');

    await db.execute(
      'CREATE INDEX idx_match_events_match ON match_events(match_id)',
    );
    await db.execute('CREATE INDEX idx_players_team ON players(team_id)');

    // Seed initial demo data
    final now = DateTime.now().toIso8601String();
    
    // Seed Teams
    await db.insert('teams', {'id': 'team_tcc', 'name': 'Thunderbolts CC', 'color_hex': '#2196F3', 'sport': 'cricket', 'created_at': now});
    await db.insert('teams', {'id': 'team_fcc', 'name': 'Fireballs CC', 'color_hex': '#F44336', 'sport': 'cricket', 'created_at': now});
    await db.insert('teams', {'id': 'team_rdf', 'name': 'Red Devils FC', 'color_hex': '#E53935', 'sport': 'football', 'created_at': now});
    await db.insert('teams', {'id': 'team_sbf', 'name': 'Sky Blues FC', 'color_hex': '#29B6F6', 'sport': 'football', 'created_at': now});
    await db.insert('teams', {'id': 'team_lac', 'name': 'Lakers City', 'color_hex': '#8E24AA', 'sport': 'basketball', 'created_at': now});
    await db.insert('teams', {'id': 'team_wab', 'name': 'Warriors Bay', 'color_hex': '#FFB300', 'sport': 'basketball', 'created_at': now});

    // Seed Cricket Players
    await db.insert('players', {'id': 'p_tcc1', 'team_id': 'team_tcc', 'name': 'John Smith', 'jersey_number': 17, 'position': 'Batsman', 'created_at': now});
    await db.insert('players', {'id': 'p_tcc2', 'team_id': 'team_tcc', 'name': 'Michael Hussey', 'jersey_number': 12, 'position': 'Batsman', 'created_at': now});
    await db.insert('players', {'id': 'p_tcc3', 'team_id': 'team_tcc', 'name': 'David Warner', 'jersey_number': 31, 'position': 'Batsman', 'created_at': now});
    await db.insert('players', {'id': 'p_tcc4', 'team_id': 'team_tcc', 'name': 'Pat Cummins', 'jersey_number': 30, 'position': 'Bowler', 'created_at': now});
    await db.insert('players', {'id': 'p_tcc5', 'team_id': 'team_tcc', 'name': 'Mitchell Starc', 'jersey_number': 56, 'position': 'Bowler', 'created_at': now});

    await db.insert('players', {'id': 'p_fcc1', 'team_id': 'team_fcc', 'name': 'Virat Kohli', 'jersey_number': 18, 'position': 'Batsman', 'created_at': now});
    await db.insert('players', {'id': 'p_fcc2', 'team_id': 'team_fcc', 'name': 'Rohit Sharma', 'jersey_number': 45, 'position': 'Batsman', 'created_at': now});
    await db.insert('players', {'id': 'p_fcc3', 'team_id': 'team_fcc', 'name': 'Jasprit Bumrah', 'jersey_number': 93, 'position': 'Bowler', 'created_at': now});
    await db.insert('players', {'id': 'p_fcc4', 'team_id': 'team_fcc', 'name': 'Hardik Pandya', 'jersey_number': 33, 'position': 'All-Rounder', 'created_at': now});

    // Seed Football Players
    await db.insert('players', {'id': 'p_rdf1', 'team_id': 'team_rdf', 'name': 'Marcus Rashford', 'jersey_number': 10, 'position': 'Forward', 'created_at': now});
    await db.insert('players', {'id': 'p_rdf2', 'team_id': 'team_rdf', 'name': 'Bruno Fernandes', 'jersey_number': 8, 'position': 'Midfielder', 'created_at': now});
    await db.insert('players', {'id': 'p_rdf3', 'team_id': 'team_rdf', 'name': 'Casemiro', 'jersey_number': 18, 'position': 'Midfielder', 'created_at': now});
    await db.insert('players', {'id': 'p_rdf4', 'team_id': 'team_rdf', 'name': 'Harry Maguire', 'jersey_number': 5, 'position': 'Defender', 'created_at': now});

    await db.insert('players', {'id': 'p_sbf1', 'team_id': 'team_sbf', 'name': 'Erling Haaland', 'jersey_number': 9, 'position': 'Forward', 'created_at': now});
    await db.insert('players', {'id': 'p_sbf2', 'team_id': 'team_sbf', 'name': 'Kevin De Bruyne', 'jersey_number': 17, 'position': 'Midfielder', 'created_at': now});
    await db.insert('players', {'id': 'p_sbf3', 'team_id': 'team_sbf', 'name': 'Phil Foden', 'jersey_number': 47, 'position': 'Midfielder', 'created_at': now});
    await db.insert('players', {'id': 'p_sbf4', 'team_id': 'team_sbf', 'name': 'Rodri', 'jersey_number': 16, 'position': 'Midfielder', 'created_at': now});

    // Seed Basketball Players
    await db.insert('players', {'id': 'p_lac1', 'team_id': 'team_lac', 'name': 'LeBron James', 'jersey_number': 23, 'position': 'Forward', 'created_at': now});
    await db.insert('players', {'id': 'p_lac2', 'team_id': 'team_lac', 'name': 'Anthony Davis', 'jersey_number': 3, 'position': 'Center', 'created_at': now});
    await db.insert('players', {'id': 'p_lac3', 'team_id': 'team_lac', 'name': 'Austin Reaves', 'jersey_number': 15, 'position': 'Guard', 'created_at': now});

    await db.insert('players', {'id': 'p_wab1', 'team_id': 'team_wab', 'name': 'Stephen Curry', 'jersey_number': 30, 'position': 'Guard', 'created_at': now});
    await db.insert('players', {'id': 'p_wab2', 'team_id': 'team_wab', 'name': 'Klay Thompson', 'jersey_number': 11, 'position': 'Guard', 'created_at': now});
    await db.insert('players', {'id': 'p_wab3', 'team_id': 'team_wab', 'name': 'Draymond Green', 'jersey_number': 23, 'position': 'Forward', 'created_at': now});
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Future migrations.
  }

  /// Encodes a map/list to JSON for storage.
  static String encodeJson(Object value) => jsonEncode(value);

  /// Decodes JSON from storage.
  static dynamic decodeJson(String value) => jsonDecode(value);

  /// Closes the database connection.
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
