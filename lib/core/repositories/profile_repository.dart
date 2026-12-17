import 'package:drift/drift.dart';

import '../database/app_database.dart';

enum TrainingExperience { beginner, intermediate, advanced }

class ProfileRepository {
  ProfileRepository(this._db, {DateTime Function()? now})
    : _now = now ?? DateTime.now;
  final AppDatabase _db;
  final DateTime Function() _now;

  Future<UserProfile?> read() => (_db.select(
    _db.userProfiles,
  )..where((row) => row.id.equals(1))).getSingleOrNull();

  Stream<UserProfile?> watch() => (_db.select(
    _db.userProfiles,
  )..where((row) => row.id.equals(1))).watchSingleOrNull();

  Future<void> save({
    required bool adultConfirmed,
    String? nickname,
    TrainingExperience? experience,
    String? goal,
  }) async {
    String? clean(String? input, int max) {
      final value = input?.trim();
      if (value == null || value.isEmpty) return null;
      if (value.length > max) throw ArgumentError('Text is too long');
      return value;
    }

    final name = clean(nickname, 80);
    final cleanedGoal = clean(goal, 200);
    final now = _now().toUtc().millisecondsSinceEpoch;
    await _db.transaction(() async {
      final existing = await read();
      await _db
          .into(_db.userProfiles)
          .insertOnConflictUpdate(
            UserProfilesCompanion(
              id: const Value(1),
              nickname: Value(name),
              adultConfirmed: Value(adultConfirmed ? 1 : 0),
              experience: Value(experience?.name),
              goal: Value(cleanedGoal),
              createdAt: Value(existing?.createdAt ?? now),
              updatedAt: Value(now),
            ),
          );
    });
  }
}
