import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Reserved keys, separate from the SQLite user-data backup and display cache.
/// No purchase verification or encryption of the whole SQLite database is implied.
enum SecureKey {
  backupKeyMaterial('fitman.backup.key-material.v1'),
  purchaseObservation('fitman.billing.observation.v1');

  const SecureKey(this.storageKey);
  final String storageKey;
}

abstract interface class SecureStore {
  Future<String?> read(SecureKey key);
  Future<void> write(SecureKey key, String value);
  Future<void> delete(SecureKey key);
}

class PlatformSecureStore implements SecureStore {
  PlatformSecureStore({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(
              resetOnError: false,
              migrateWithBackup: true,
            ),
          );
  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(SecureKey key) => _storage.read(key: key.storageKey);

  @override
  Future<void> write(SecureKey key, String value) {
    if (value.isEmpty) throw ArgumentError('Secure value must not be empty');
    return _storage.write(key: key.storageKey, value: value);
  }

  @override
  Future<void> delete(SecureKey key) => _storage.delete(key: key.storageKey);
}
