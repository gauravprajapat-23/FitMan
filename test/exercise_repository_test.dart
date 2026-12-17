import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/database/exercise_seed.dart';
import 'package:fitman/core/database/taxonomy_seed.dart';
import 'package:fitman/core/repositories/exercise_repository.dart';
import 'package:flutter_test/flutter_test.dart';

const _taxonomy =
    '{"version":1,"muscles":[{"id":"muscle_chest","name":"Chest"},{"id":"muscle_arms","name":"Arms"},{"id":"muscle_legs","name":"Legs"}],"equipment":[{"id":"equipment_bodyweight","name":"Bodyweight"},{"id":"equipment_dumbbell","name":"Dumbbell"}]}';

Map<String, dynamic> _entry({
  required String id,
  required String name,
  required String equipment,
  required List<String> primary,
  List<String> secondary = const [],
  List<String> aliases = const [],
  String category = 'strength',
}) => {
  'id': id,
  'name': name,
  'equipment': equipment,
  'category': category,
  'difficulty': 'beginner',
  'load_mode': equipment == 'equipment_bodyweight' ? 'bodyweight' : 'external',
  'primary': primary,
  'secondary': secondary,
  'aliases': aliases,
  'instructions': 'Technical fixture only.',
  'cautions': 'Fixture caution.',
  'asset_path': 'assets/catalog/example.png',
  'asset_alt': 'Fixture illustration',
  'source_ref': 'Synthetic test fixture',
};

final _pushup = _entry(
  id: 'exercise_pushup',
  name: 'Push-up',
  equipment: 'equipment_bodyweight',
  primary: ['muscle_chest'],
  secondary: ['muscle_arms'],
  aliases: ['Press Up'],
);
final _press = _entry(
  id: 'exercise_press',
  name: 'Dumbbell press',
  equipment: 'equipment_dumbbell',
  primary: ['muscle_chest'],
  secondary: ['muscle_arms'],
  aliases: ['DB bench press'],
);
final _squat = _entry(
  id: 'exercise_squat',
  name: 'Bodyweight squat',
  equipment: 'equipment_bodyweight',
  primary: ['muscle_legs'],
);

String _seed(int version, List<Map<String, dynamic>> rows) =>
    jsonEncode({'version': version, 'exercises': rows});

void main() {
  late AppDatabase db;
  late ExerciseRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = ExerciseRepository(db);
    await TaxonomySeed.apply(db, _taxonomy);
    await ExerciseSeed.apply(db, _seed(1, [_pushup, _press, _squat]));
  });
  tearDown(() => db.close());

  test(
    'normalized alias search, intersections, deterministic paging',
    () async {
      expect(
        (await repo.search(query: 'PRESS--UP')).single.id,
        'exercise_pushup',
      );
      expect(
        (await repo.search(query: 'bench DB')).single.id,
        'exercise_press',
      );
      expect(await repo.search(query: "doesn't exist"), isEmpty);
      expect(
        (await repo.search(
          muscleId: 'muscle_arms',
          equipmentId: 'equipment_dumbbell',
          category: 'strength',
        )).single.id,
        'exercise_press',
      );
      expect(await repo.search(category: 'cardio'), isEmpty);
      final all = await repo.search();
      expect(all.map((e) => e.id), [
        'exercise_squat',
        'exercise_press',
        'exercise_pushup',
      ]);
      expect(
        (await repo.search(limit: 1, offset: 1)).single.id,
        'exercise_press',
      );
      expect((await repo.muscleLinks('exercise_pushup')).map((m) => m.role), [
        'primary',
        'secondary',
      ]);
    },
  );

  test(
    'idempotent seed, favorites and custom data preserved during upgrades',
    () async {
      final customId = await repo.createCustom(
        name: 'Personal press',
        equipmentId: 'equipment_dumbbell',
        muscleId: 'muscle_chest',
        instructions: 'My own notes.',
        cautions: 'My own caution.',
      );
      await repo.setFavorite('exercise_pushup', true);
      await repo.setFavorite('exercise_pushup', true);
      expect(await repo.favoriteIds(), {'exercise_pushup'});
      expect(
        (await repo.search(favoritesOnly: true)).single.id,
        'exercise_pushup',
      );
      await ExerciseSeed.apply(db, _seed(1, [_pushup, _press, _squat]));
      expect(await repo.search(), hasLength(4));

      // Retain an exercise with real history references on seed update.
      await db.customStatement(
        'INSERT INTO workout_sessions(id,title_snapshot,status,started_at,local_date,offset_minutes,checkpoint_at,updated_at) VALUES (?,?,?,?,?,?,?,?)',
        ['session', 'Fixture', 'active', 1, '2026-12-18', 0, 1, 1],
      );
      await db.customStatement(
        'INSERT INTO session_exercises(id,session_id,exercise_id,name_snapshot,load_mode_snapshot,position,targets_json) VALUES (?,?,?,?,?,?,?)',
        [
          'row',
          'session',
          'exercise_pushup',
          'Old push-up',
          'bodyweight',
          0,
          '{}',
        ],
      );

      await ExerciseSeed.apply(
        db,
        _seed(2, [
          {..._press, 'name': 'DB bench press'},
        ]),
      );
      expect((await repo.detail('exercise_pushup'))!.isArchived, 1);
      expect(await repo.isFavorite('exercise_pushup'), isTrue);
      expect(await repo.search(favoritesOnly: true), isEmpty);
      expect(await repo.detail(customId), isNotNull);
      expect((await repo.detail(customId))!.isCustom, 1);
      expect(await db.select(db.sessionExercises).get(), hasLength(1));
      expect((await repo.detail('exercise_press'))!.contentVersion, 2);
      await repo.setFavorite('exercise_pushup', false);
      expect(await repo.isFavorite('exercise_pushup'), isFalse);
    },
  );

  test(
    'invalid, duplicate, mutated and downgraded manifests rejected',
    () async {
      await expectLater(
        ExerciseSeed.apply(db, _seed(1, [_pushup])),
        throwsStateError,
      );
      await expectLater(
        ExerciseSeed.apply(db, _seed(2, [_pushup, _pushup])),
        throwsFormatException,
      );
      await expectLater(
        ExerciseSeed.apply(
          db,
          _seed(2, [
            {..._press, 'equipment': 'missing'},
          ]),
        ),
        throwsFormatException,
      );
      await expectLater(
        ExerciseSeed.apply(
          db,
          _seed(2, [
            {
              ..._press,
              'secondary': ['muscle_chest'],
            },
          ]),
        ),
        throwsFormatException,
      );
      await expectLater(
        ExerciseSeed.apply(
          db,
          _seed(2, [
            {..._press, 'asset_path': 'https://bad.example/image'},
          ]),
        ),
        throwsFormatException,
      );
      expect(await repo.search(), hasLength(3));
      await ExerciseSeed.apply(db, _seed(2, [_pushup]));
      await expectLater(
        ExerciseSeed.apply(db, _seed(1, [_pushup, _press, _squat])),
        throwsStateError,
      );
    },
  );

  test('late failed upsert rolls back archive, links and metadata', () async {
    await db.customStatement(
      "CREATE TRIGGER reject_exercise BEFORE UPDATE ON exercises WHEN NEW.name = 'Blocked' BEGIN SELECT RAISE(ABORT, 'test failure'); END",
    );
    await expectLater(
      ExerciseSeed.apply(
        db,
        _seed(2, [
          {..._press, 'name': 'Blocked'},
        ]),
      ),
      throwsA(anything),
    );
    expect(await repo.search(), hasLength(3));
    expect((await repo.detail('exercise_press'))!.name, 'Dumbbell press');
    expect(await repo.muscleLinks('exercise_pushup'), hasLength(2));
    await db.customStatement('DROP TRIGGER reject_exercise');
    await ExerciseSeed.apply(db, _seed(2, [_press]));
    expect(await repo.search(), hasLength(1));
  });

  test('custom validation and unique IDs', () async {
    Future<String> create() => repo.createCustom(
      name: 'Push-up',
      equipmentId: 'equipment_bodyweight',
      muscleId: 'muscle_chest',
      instructions: 'My note',
      cautions: 'My caution',
    );
    final first = await create();
    final second = await create();
    expect(first, isNot(second));
    expect(first, startsWith('custom_'));
    expect((await repo.detail('exercise_pushup'))!.isCustom, 0);
    await expectLater(
      repo.createCustom(
        name: ' ',
        equipmentId: 'equipment_bodyweight',
        muscleId: 'muscle_chest',
        instructions: 'x',
        cautions: 'x',
      ),
      throwsArgumentError,
    );
    await expectLater(
      repo.createCustom(
        name: 'Test',
        equipmentId: 'missing',
        muscleId: 'muscle_chest',
        instructions: 'x',
        cautions: 'x',
      ),
      throwsArgumentError,
    );
    expect(await repo.search(), hasLength(5));
  });
}
