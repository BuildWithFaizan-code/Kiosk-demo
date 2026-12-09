import 'dart:io' show Platform, Directory;
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class LocalDatabase {
  static Database? _database;

  static Future<Database?> get database async {
    if (kIsWeb) return null;
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database;
  }

  static Future<Database?> _initDatabase() async {
    if (kIsWeb) {
      return null;
    }

    // Native Desktop FFI initialization
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final Directory docDir = await getApplicationDocumentsDirectory();
    final String dbPath = join(docDir.path, 'kiosksft_hotel.db');

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    // Welcome action logging table
    await db.execute('''
      CREATE TABLE welcome_actions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        action_type TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        is_synced INTEGER NOT NULL DEFAULT 0,
        updated_at INTEGER NOT NULL
      )
    ''');

    // Check-in sessions table
    await db.execute('''
      CREATE TABLE checkin_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        guest_name TEXT,
        guest_email TEXT,
        guest_phone TEXT,
        id_scanned INTEGER DEFAULT 0,
        selected_room TEXT,
        room_rate REAL,
        payment_method TEXT,
        total_amount REAL,
        assigned_suite TEXT DEFAULT 'Suite 402',
        status TEXT DEFAULT 'IN_PROGRESS',
        is_synced INTEGER NOT NULL DEFAULT 0,
        updated_at INTEGER NOT NULL
      )
    ''');
  }
}
