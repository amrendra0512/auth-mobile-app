import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SecureEnv {
  static const _storage = FlutterSecureStorage();

  /// In-memory secure env map
  static Map<String, String> env = {};

  /// Load ALL .env keys → secure storage → in memory
  static Future<void> init() async {
    final Map<String, String> result = {};

    for (final entry in dotenv.env.entries) {
      final envKey = entry.key;
      final envValue = entry.value;

      final storageKey = "env_$envKey";

      // 1️⃣ Try reading from secure storage
      String? stored = await _storage.read(key: storageKey);

      // 2️⃣ First time → store .env value
      if (stored == null || stored.isEmpty) {
        stored = envValue; // default from env
        await _storage.write(key: storageKey, value: stored);
      }

      result[envKey] = stored;
    }

    // save local cache
    env = result;
  }

  /// Get secure env value (returns null if missing)
  static String? getNullable(String key) {
    return env[key];
  }

  /// Get secure env value (never crash)
  static String getOrDefault(String key, String defaultValue) {
    return env[key] ?? defaultValue;
  }

  /// Safer get (returns empty string instead of exception)
  static String getSafe(String key) {
    return env[key] ?? '';
  }
}
