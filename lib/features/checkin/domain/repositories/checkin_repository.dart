abstract class CheckinRepository {
  /// Create or update a local check-in session record
  Future<int> saveCheckinSession(Map<String, dynamic> sessionData);

  /// Fetch local check-in session by ID
  Future<Map<String, dynamic>?> getCheckinSession(int id);

  /// Get all unsynced check-in sessions
  Future<List<Map<String, dynamic>>> getUnsyncedSessions();

  /// Mark a check-in session as synced
  Future<void> markSessionAsSynced(int id);
}
