import 'dart:math';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/exercise_seed.dart';

class ExerciseRepository {
  ExerciseRepository(this.db);
  final AppDatabase db;

  /// Parameterized intersection filtering and offset paging, ordered by
  /// case-insensitive display name and stable ID. Aliases share search_text.
  Future<List<Exercise>> search({
    String query = '',
    String? muscleId,
    String? equipmentId,
    String? category,
    bool favoritesOnly = false,
    int limit = 40,
    int offset = 0,
  }) async {
    if (limit < 1 || limit > 200 || offset < 0 || query.length > 500) {
      throw ArgumentError('Invalid exercise search parameters');
    }
    final terms = normalizeExerciseSearch(
      query,
    ).split(' ').where((t) => t.isNotEmpty).toSet();
    final filters = <String>['e.is_archived = 0', 'e.id IS NOT NULL'];
    final args = <Variable>[];
    for (final term in terms) {
      // instr matches literal text (never SQL wildcard characters).
      filters.add('instr(e.search_text, ?) > 0');
      args.add(Variable.withString(term));
    }
    if (muscleId != null) {
      filters.add(
        'EXISTS (SELECT 1 FROM exercise_muscles m WHERE m.exercise_id=e.id AND m.muscle_id=?)',
      );
      args.add(Variable.withString(muscleId));
    }
    if (equipmentId != null) {
      filters.add('e.equipment_id = ?');
      args.add(Variable.withString(equipmentId));
    }
    if (category != null) {
      filters.add('e.category = ?');
      args.add(Variable.withString(category));
    }
    if (favoritesOnly) {
      filters.add(
        'EXISTS (SELECT 1 FROM exercise_favorites f WHERE f.exercise_id=e.id)',
      );
    }
    args.addAll([Variable.withInt(limit), Variable.withInt(offset)]);
    final rows = await db
        .customSelect(
          'SELECT e.* FROM exercises e WHERE ${filters.join(' AND ')} '
          'ORDER BY e.name COLLATE NOCASE, e.id LIMIT ? OFFSET ?',
          variables: args,
          readsFrom: {db.exercises, db.exerciseMuscles, db.exerciseFavorites},
        )
        .get();
    return rows.map((row) => db.exercises.map(row.data)).toList();
  }

  Future<Exercise?> detail(String id) => (db.select(
    db.exercises,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<MuscleGroup>> muscles() => (db.select(
    db.muscleGroups,
  )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();

  Future<List<EquipmentData>> equipment() => (db.select(
    db.equipment,
  )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();

  Future<List<ExerciseMuscle>> muscleLinks(String id) =>
      (db.select(db.exerciseMuscles)
            ..where((t) => t.exerciseId.equals(id))
            ..orderBy([
              (t) => OrderingTerm.asc(t.role),
              (t) => OrderingTerm.asc(t.muscleId),
            ]))
          .get();

  Future<bool> isFavorite(String id) async =>
      (await (db.select(
        db.exerciseFavorites,
      )..where((t) => t.exerciseId.equals(id))).getSingleOrNull()) !=
      null;

  Future<Set<String>> favoriteIds() async =>
      (await db.select(db.exerciseFavorites).get())
          .map((f) => f.exerciseId)
          .whereType<String>()
          .toSet();

  Future<void> setFavorite(String id, bool favorite) async {
    await db.transaction(() async {
      if (favorite) {
        final exercise = await detail(id);
        if (exercise == null || exercise.isArchived == 1) {
          throw ArgumentError('Cannot favorite an unavailable exercise');
        }
        await db
            .into(db.exerciseFavorites)
            .insert(
              ExerciseFavoritesCompanion.insert(
                exerciseId: Value(id),
                createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
              ),
              mode: InsertMode.insertOrIgnore,
            );
      } else {
        await (db.delete(
          db.exerciseFavorites,
        )..where((t) => t.exerciseId.equals(id))).go();
      }
    });
  }

  /// User-defined data stays local and uses a separate ID namespace. Never
  /// recycles or replaces a master exercise.
  Future<String> createCustom({
    required String name,
    required String equipmentId,
    required String muscleId,
    required String instructions,
    required String cautions,
  }) async {
    final title = name.trim();
    final steps = instructions.trim();
    final warnings = cautions.trim();
    if (title.isEmpty ||
        title.length > 200 ||
        normalizeExerciseSearch(title).isEmpty ||
        steps.isEmpty ||
        steps.length > 4096 ||
        warnings.isEmpty ||
        warnings.length > 4096) {
      throw ArgumentError('Invalid custom exercise fields');
    }
    return db.transaction(() async {
      final validEquipment = await (db.select(
        db.equipment,
      )..where((t) => t.id.equals(equipmentId))).getSingleOrNull();
      final validMuscle = await (db.select(
        db.muscleGroups,
      )..where((t) => t.id.equals(muscleId))).getSingleOrNull();
      if (validEquipment == null || validMuscle == null) {
        throw ArgumentError('Unknown custom exercise taxonomy');
      }
      final random = Random.secure();
      String id;
      do {
        id =
            'custom_${List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join()}';
      } while (await detail(id) != null);
      await db
          .into(db.exercises)
          .insert(
            ExercisesCompanion.insert(
              id: Value(id),
              name: title,
              searchText: normalizeExerciseSearch(title),
              equipmentId: Value(equipmentId),
              category: 'strength',
              loadMode: equipmentId == 'equipment_bodyweight'
                  ? 'bodyweight'
                  : 'external',
              instructions: steps,
              cautions: Value(warnings),
              sourceRef: const Value('User-created local record'),
              isCustom: const Value(1),
              updatedAt: DateTime.now().toUtc().millisecondsSinceEpoch,
            ),
          );
      await db
          .into(db.exerciseMuscles)
          .insert(
            ExerciseMusclesCompanion.insert(
              exerciseId: id,
              muscleId: muscleId,
              role: 'primary',
            ),
          );
      return id;
    });
  }
}
