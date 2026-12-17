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

/// Run twice with the same unique run ID and --no-uninstall, force-stopping
/// the test app between the write and verify phases. Never uses real user data.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const phase = String.fromEnvironment('FITMAN_PROBE_PHASE');
  const runId = String.fromEnvironment('FITMAN_PROBE_ID');

  testWidgets('Cold process restart preserves database and secure value', (
    tester,
  ) async {
    expect(Platform.isAndroid, isTrue);
    expect(phase, anyOf('write', 'verify'));
    expect(runId, matches(RegExp(r'^[a-zA-Z0-9_-]{8,48}$')));
    final support = await getApplicationSupportDirectory();
    final dir = Directory('${support.path}/foundation_restart_$runId');
    final file = File('${dir.path}/fixture.sqlite');
    final previousPid = File('${dir.path}/writer.pid');
    final secure = PlatformSecureStore(
      storage: FlutterSecureStorage(
        aOptions: AndroidOptions(
          storageNamespace: 'fitman_restart_$runId',
          resetOnError: false,
          migrateWithBackup: true,
        ),
      ),
    );
    const key = SecureKey.backupKeyMaterial;
    final value = 'synthetic-restart-$runId';
    if (phase == 'write') {
      expect(await dir.exists(), isFalse, reason: 'Use a fresh run ID');
      expect(await secure.read(key), isNull);
      await dir.create();
    } else {
      expect(await file.exists(), isTrue);
      expect(await previousPid.exists(), isTrue);
      expect(
        await previousPid.readAsString(),
        isNot(pid.toString()),
        reason: 'Verify from a different Android process',
      );
    }
    final db = AppDatabase(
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
      final profile = ProfileRepository(db);
      final settings = SettingsRepository(db);
      if (phase == 'write') {
        await profile.save(adultConfirmed: true, nickname: value);
        await settings.write(SettingsRepository.appearance, AppAppearance.dark);
        await secure.write(key, value);
        await previousPid.writeAsString(pid.toString(), flush: true);
      } else {
        expect((await profile.read())?.nickname, value);
        expect(
          await settings.read(SettingsRepository.appearance),
          AppAppearance.dark,
        );
        expect(await secure.read(key), value);
        expect(
          await db.customSelect('PRAGMA foreign_key_check').get(),
          isEmpty,
        );
        expect(
          (await db.customSelect('PRAGMA integrity_check').getSingle())
              .read<String>('integrity_check'),
          'ok',
        );
        await secure.delete(key);
        expect(await secure.read(key), isNull);
      }
    } finally {
      await db.close();
    }
    if (phase == 'verify') await dir.delete(recursive: true);
  });
}
