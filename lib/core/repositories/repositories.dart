import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../database/app_database.dart';
import '../storage/secure_store.dart';
import 'profile_repository.dart';
import 'settings_repository.dart';

/// Bootstrap overrides databaseProvider only after successful local open.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw StateError('Local database has not been initialized'),
);
final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(databaseProvider)),
);
final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(databaseProvider)),
);
final secureStoreProvider = Provider<SecureStore>(
  (ref) => PlatformSecureStore(),
);
