import 'package:flutter/foundation.dart';
import 'package:kiosksft_hotel/core/database/local_database.dart';
import 'package:kiosksft_hotel/features/welcome/domain/repositories/welcome_repository.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class WelcomeRepositoryImpl implements WelcomeRepository {
  final List<Map<String, dynamic>> _inMemoryActions = [];

  @override
  Future<void> logAction(String actionType) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final Map<String, dynamic> actionData = {
      'id': _inMemoryActions.length + 1,
      'action_type': actionType,
      'timestamp': now,
      'is_synced': 0, // False by default
      'updated_at': now,
    };

    if (kIsWeb) {
      _inMemoryActions.add(actionData);
      return;
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      await db.insert(
        'welcome_actions',
        actionData,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getActionLogs() async {
    if (kIsWeb) {
      return List.from(_inMemoryActions.reversed);
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      return await db.query('welcome_actions', orderBy: 'timestamp DESC');
    }
    return [];
  }

  @override
  Future<List<Map<String, dynamic>>> getUnsyncedActions() async {
    if (kIsWeb) {
      return _inMemoryActions.where((item) => item['is_synced'] == 0).toList();
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      return await db.query(
        'welcome_actions',
        where: 'is_synced = ?',
        whereArgs: [0],
        orderBy: 'timestamp ASC',
      );
    }
    return [];
  }

  @override
  Future<void> markActionAsSynced(int id) async {
    final int now = DateTime.now().millisecondsSinceEpoch;

    if (kIsWeb) {
      final index = _inMemoryActions.indexWhere((item) => item['id'] == id);
      if (index != -1) {
        _inMemoryActions[index]['is_synced'] = 1;
        _inMemoryActions[index]['updated_at'] = now;
      }
      return;
    }

    final Database? db = await LocalDatabase.database;
    if (db != null) {
      await db.update(
        'welcome_actions',
        {
          'is_synced': 1, // True
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }
}
