import 'dart:io';

import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/database/taxonomy_seed.dart';
import 'package:fitman/core/repositories/profile_repository.dart';
import 'package:fitman/core/repositories/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// Test-only reader with a future schema version. No migration is performed:
/// it checks that a rejected downgrade did not delete or rewrite records.
class _FutureVersionDatabase extends AppDatabase {
  _FutureVersionDatabase(File file) : super(NativeDatabase(file));

  @override
  int get schemaVersion => 2;
}

void main() {
  late Directory directory;
  late File file;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('fitman-db-test-');
    file = File('${directory.path}/test.sqlite');
  });

  tearDown(() async {
    await directory.delete(recursive: true);
  });

  test('profile, settings, taxonomy and constraints survive reopen', () async {
    const seed =
        '{"version":1,"muscles":[{"id":"m","name":"Chest"}],"equipment":[]}';
    final first = AppDatabase(NativeDatabase(file));
    try {
      final profile = ProfileRepository(first);
      await profile.save(
        adultConfirmed: true,
        nickname: 'Persistence fixture',
        experience: TrainingExperience.beginner,
      );
      await SettingsRepository(
        first,
      ).write(SettingsRepository.weightUnit, WeightUnit.lb);
      await TaxonomySeed.apply(first, seed);
      await first.customStatement(
        'INSERT INTO workout_sessions'
        '(id,title_snapshot,status,started_at,local_date,offset_minutes,'
        'checkpoint_at,updated_at) VALUES (?,?,?,?,?,?,?,?)',
        ['a', 'Test', 'active', 1, '2026-12-17', 0, 1, 1],
      );
    } finally {
      await first.close();
    }

    final reopened = AppDatabase(NativeDatabase(file));
    try {
      expect(
        (await ProfileRepository(reopened).read())?.nickname,
        'Persistence fixture',
      );
      expect(
        await SettingsRepository(reopened).read(SettingsRepository.weightUnit),
        WeightUnit.lb,
      );
      await TaxonomySeed.apply(reopened, seed);
      final count = await reopened
          .customSelect('SELECT COUNT(*) AS n FROM muscle_groups')
          .getSingle();
      expect(count.read<int>('n'), 1);

      expect(
        (await reopened.customSelect('PRAGMA user_version').getSingle())
            .read<int>('user_version'),
        1,
      );
      expect(
        (await reopened.customSelect('PRAGMA foreign_keys').getSingle())
            .read<int>('foreign_keys'),
        1,
      );
      expect(
        await reopened.customSelect('PRAGMA foreign_key_check').get(),
        isEmpty,
      );
      await expectLater(
        reopened.customStatement(
          'INSERT INTO workout_sessions'
          '(id,title_snapshot,status,started_at,local_date,offset_minutes,'
          'checkpoint_at,updated_at) VALUES (?,?,?,?,?,?,?,?)',
          ['b', 'Test', 'paused', 1, '2026-12-17', 0, 1, 1],
        ),
        throwsA(anything),
      );
      await expectLater(
        reopened.customStatement(
          'INSERT INTO exercise_muscles '
          '(exercise_id,muscle_id,role) VALUES (?,?,?)',
          ['missing', 'm', 'primary'],
        ),
        throwsA(anything),
      );
      final indexes = await reopened
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type='index' "
            "AND name IN ('one_live_session','goal_one_active')",
          )
          .get();
      expect(indexes.map((r) => r.read<String>('name')).toSet(), {
        'one_live_session',
        'goal_one_active',
      });
    } finally {
      await reopened.close();
    }
  });

  test('unsupported schema version fails without dropping records', () async {
    final first = AppDatabase(NativeDatabase(file));
    try {
      await ProfileRepository(
        first,
      ).save(adultConfirmed: true, nickname: 'Keep me');
      await first.customStatement('PRAGMA user_version = 2');
    } finally {
      await first.close();
    }

    final unsupported = AppDatabase(NativeDatabase(file));
    try {
      await expectLater(
        unsupported.customSelect('SELECT 1').getSingle(),
        throwsA(anything),
      );
    } finally {
      await unsupported.close();
    }

    final readBack = _FutureVersionDatabase(file);
    try {
      expect((await ProfileRepository(readBack).read())?.nickname, 'Keep me');
      expect(
        (await readBack.customSelect('PRAGMA user_version').getSingle())
            .read<int>('user_version'),
        2,
      );
    } finally {
      await readBack.close();
    }
  });
}
