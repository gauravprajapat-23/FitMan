import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/database/taxonomy_seed.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());
  test(
    'taxonomy seed is idempotent and rejects mutated same version',
    () async {
      const seed =
          '{"version":1,"muscles":[{"id":"m","name":"Chest"}],"equipment":[]}';
      await TaxonomySeed.apply(db, seed);
      await TaxonomySeed.apply(db, seed);
      expect(
        (await db
                .customSelect('SELECT COUNT(*) AS n FROM muscle_groups')
                .getSingle())
            .read<int>('n'),
        1,
      );
      await expectLater(
        TaxonomySeed.apply(db, seed.replaceAll('Chest', 'Back')),
        throwsStateError,
      );
      expect(
        (await db.customSelect('SELECT name FROM muscle_groups').getSingle())
            .read<String>('name'),
        'Chest',
      );
    },
  );
  test('unique live session constraint', () async {
    const sql =
        'INSERT INTO workout_sessions(id,title_snapshot,status,started_at,local_date,offset_minutes,checkpoint_at,updated_at) VALUES (?,?,?,?,?,?,?,?)';
    await db.customStatement(sql, [
      'a',
      'Test',
      'active',
      1,
      '2026-12-17',
      0,
      1,
      1,
    ]);
    await expectLater(
      db.customStatement(sql, [
        'b',
        'Test',
        'paused',
        1,
        '2026-12-17',
        0,
        1,
        1,
      ]),
      throwsA(anything),
    );
    expect(
      (await db
              .customSelect('SELECT COUNT(*) AS n FROM workout_sessions')
              .getSingle())
          .read<int>('n'),
      1,
    );
  });
}
