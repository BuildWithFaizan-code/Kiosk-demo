import 'package:flutter/foundation.dart';
import 'package:kiosksft_hotel/core/database/local_database.dart';
import 'package:kiosksft_hotel/features/checkin/domain/repositories/checkin_repository.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class CheckinRepositoryImpl implements CheckinRepository {
  final Map<int, Map<String, dynamic>> _inMemorySessions = {};
  int _nextId = 1;

  @override
  Future<int> saveCheckinSession(Map<String, dynamic> sessionData) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final Map<String, dynamic> dataToInsert = Map.from(sessionData);
    dataToInsert['updated_at'] = now;
    dataToInsert['is_synced'] = dataToInsert['is_synced'] ?? 0;

    if (kIsWeb) {
      final int id = dataToInsert['id'] ?? _nextId++;
      dataToInsert['id'] = id;
      _inMemorySessions[id] = dataToInsert;
      return id;
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      if (dataToInsert.containsKey('id') && dataToInsert['id'] != null) {
        final int id = dataToInsert['id'];
        await db.update(
          'checkin_sessions',
          dataToInsert,
          where: 'id = ?',
          whereArgs: [id],
        );
        return id;
      } else {
        return await db.insert(
          'checkin_sessions',
          dataToInsert,
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    }
    return 0;
  }

  @override
  Future<Map<String, dynamic>?> getCheckinSession(int id) async {
    if (kIsWeb) {
      return _inMemorySessions[id];
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      final List<Map<String, dynamic>> maps = await db.query(
        'checkin_sessions',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return maps.first;
      }
    }
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> getUnsyncedSessions() async {
    if (kIsWeb) {
      return _inMemorySessions.values.where((item) => item['is_synced'] == 0).toList();
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      return await db.query(
        'checkin_sessions',
        where: 'is_synced = ?',
        whereArgs: [0],
      );
    }
    return [];
  }

  @override
  Future<void> markSessionAsSynced(int id) async {
    final int now = DateTime.now().millisecondsSinceEpoch;

    if (kIsWeb) {
      if (_inMemorySessions.containsKey(id)) {
        _inMemorySessions[id]!['is_synced'] = 1;
        _inMemorySessions[id]!['updated_at'] = now;
      }
      return;
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      await db.update(
        'checkin_sessions',
        {
          'is_synced': 1,
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }
}
