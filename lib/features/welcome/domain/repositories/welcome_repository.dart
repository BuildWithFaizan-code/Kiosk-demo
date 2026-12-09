abstract class WelcomeRepository {
  /// Logs a user action (e.g. check-in, extend stay, check-out) locally.
  Future<void> logAction(String actionType);

  /// Retrieves all local action logs from the database.
  Future<List<Map<String, dynamic>>> getActionLogs();

  /// Retrieves any unsynced actions from the database.
  Future<List<Map<String, dynamic>>> getUnsyncedActions();

  /// Marks a specific action as successfully synced.
  Future<void> markActionAsSynced(int id);
}
