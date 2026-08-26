class DatabaseManager {
  late final String connectionString = _establishConnection();

  String _establishConnection() {
    print('  [DB] Connecting to PostgreSQL at localhost:5432...');
    return 'postgres://admin:secret@localhost:5432/app_db';
  }
}

Never throwSystemError(String message) {
  throw ArgumentError('Critical System Error: $message');
}

void validatePayload(Object? payload) {
  if (payload == null) {
    throwSystemError('Payload cannot be null');
  }
  print('Payload verified cleanly (Length: ${payload.toString().length})');
}

class CacheService {
  String? _cachedAuthToken = 'bearer_token_xyz987';

  void inspectToken() {
    final token = _cachedAuthToken;
    if (token != null) {
      print('Cached token length: ${token.length}');
    }
  }
}

class LateFieldHolder {
  late String uninitializedProperty;
}

Map<String, List<int>?>? fetchUserMetrics() => null;

class AdvancedNullSafetyModule {
  static void run() {
    print('=== 09. Advanced Null Safety ===');

    var db = DatabaseManager();
    print('Accessing connectionString:');
    print('Connection string: ${db.connectionString}');

    validatePayload('Data Payload String');
    CacheService().inspectToken();

    var lateHolder = LateFieldHolder();
    try {
      print(lateHolder.uninitializedProperty);
    } catch (e) {
      print('Caught expected LateInitializationError: $e');
    }

    lateHolder.uninitializedProperty = 'Now safely initialized!';
    print('Property value after initialization: ${lateHolder.uninitializedProperty}');

    Map<String, List<int>?>? userMetrics = fetchUserMetrics();
    int scoreCount = userMetrics?['scores']?.length ?? 0;
    print('Score count fallback value (userMetrics is null): $scoreCount');

    String? getNullableSetting(bool isAvailable) =>
        isAvailable ? 'DarkMode_Enabled' : null;

    String? setting = getNullableSetting(true);
    if (setting != null) {
      print('Active setting uppercase: ${setting.toUpperCase()}');
    }
  }
}