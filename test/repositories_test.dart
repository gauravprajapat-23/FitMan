import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/repositories/profile_repository.dart';
import 'package:fitman/core/repositories/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async => db.close());

  test('singleton profile update preserves created date', () async {
    var now = DateTime.utc(2026, 12, 17);
    final repo = ProfileRepository(db, now: () => now);
    expect(await repo.read(), isNull);
    await repo.save(
      adultConfirmed: true,
      nickname: '  Test  ',
      experience: TrainingExperience.beginner,
    );
    final first = (await repo.read())!;
    expect(first.nickname, 'Test');
    now = now.add(const Duration(minutes: 1));
    await repo.save(adultConfirmed: true, nickname: 'Updated');
    final next = (await repo.read())!;
    expect(next.nickname, 'Updated');
    expect(next.createdAt, first.createdAt);
    expect(next.updatedAt, greaterThan(first.updatedAt));
    expect(await db.select(db.userProfiles).get(), hasLength(1));
  });

  test('settings defaults, persistence and malformed fallback', () async {
    final repo = SettingsRepository(db);
    expect(await repo.read(SettingsRepository.weightUnit), WeightUnit.kg);
    await repo.write(SettingsRepository.weightUnit, WeightUnit.lb);
    expect(await repo.read(SettingsRepository.weightUnit), WeightUnit.lb);
    await db.customStatement(
      'UPDATE app_settings SET value_json=? WHERE key=?',
      ['{broken', 'units.weight'],
    );
    expect(await repo.read(SettingsRepository.weightUnit), WeightUnit.kg);
  });
}
