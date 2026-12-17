import 'dart:io';

import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/repositories/profile_repository.dart';
import 'package:fitman/core/repositories/settings_repository.dart';
import 'package:fitman/core/storage/secure_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Android app-private database persists across connections', (
    tester,
  ) async {
    expect(Platform.isAndroid, isTrue, reason: 'Run on an Android test device');
    final parent = await getApplicationSupportDirectory();
    final dir = await parent.createTemp('fitman-foundation-test-');
    final file = File('${dir.path}/fixture.sqlite');
    AppDatabase open() => AppDatabase(
      NativeDatabase.createInBackground(
        file,
        setup: (db) {
          db.execute('PRAGMA foreign_keys = ON');
          db.execute('PRAGMA busy_timeout = 5000');
          db.execute('PRAGMA journal_mode = WAL');
        },
      ),
    );
    try {
      final first = open();
      try {
        await ProfileRepository(
          first,
        ).save(adultConfirmed: true, nickname: 'Android fixture');
        await SettingsRepository(
          first,
        ).write(SettingsRepository.appearance, AppAppearance.dark);
      } finally {
        await first.close();
      }

      final reopened = open();
      try {
        expect(
          (await ProfileRepository(reopened).read())?.nickname,
          'Android fixture',
        );
        expect(
          await SettingsRepository(
            reopened,
          ).read(SettingsRepository.appearance),
          AppAppearance.dark,
        );
        expect(
          (await reopened.customSelect('PRAGMA journal_mode').getSingle())
              .read<String>('journal_mode')
              .toLowerCase(),
          'wal',
        );
      } finally {
        await reopened.close();
      }
    } finally {
      await dir.delete(recursive: true);
    }
  });

  testWidgets('Android secure storage real plugin read/write/delete roundtrip', (
    tester,
  ) async {
    expect(Platform.isAndroid, isTrue, reason: 'Run on an Android test device');

    // Unique storage namespace isolates synthetic test values from app secrets.
    final namespace =
        'fitman_foundation_test_${DateTime.now().microsecondsSinceEpoch}';
    final options = AndroidOptions(
      storageNamespace: namespace,
      resetOnError: false,
      migrateWithBackup: true,
    );
    PlatformSecureStore open() =>
        PlatformSecureStore(storage: FlutterSecureStorage(aOptions: options));
    const key = SecureKey.backupKeyMaterial;
    final first = open();
    try {
      expect(await first.read(key), isNull);
      await first.write(key, 'synthetic-foundation-fixture');
      // A new adapter verifies the real plugin can read persisted data.
      final reopened = open();
      expect(await reopened.read(key), 'synthetic-foundation-fixture');
      await reopened.delete(key);
      expect(await open().read(key), isNull);
    } finally {
      await first.delete(key);
    }
  });
}
