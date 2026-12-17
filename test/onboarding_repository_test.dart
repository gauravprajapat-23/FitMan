import 'dart:io';

import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/repositories/onboarding_repository.dart';
import 'package:fitman/core/repositories/profile_repository.dart';
import 'package:fitman/core/repositories/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('intro and completed setup survive actual database reopen', () async {
    final dir = await Directory.systemTemp.createTemp('fitman-setup-');
    final file = File('${dir.path}/fixture.sqlite');
    var db = AppDatabase(NativeDatabase(file));
    try {
      expect(await OnboardingRepository(db).stage(), SetupStage.introduction);
      await OnboardingRepository(db).markIntroSeen(true);
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      expect(await OnboardingRepository(db).stage(), SetupStage.profile);
      await OnboardingRepository(db).complete(
        adult: true,
        weightUnit: WeightUnit.kg,
        lengthUnit: LengthUnit.cm,
      );
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      expect(await OnboardingRepository(db).stage(), SetupStage.ready);
      expect((await ProfileRepository(db).read())!.adultConfirmed, 1);
      expect(await db.select(db.bodyMeasurements).get(), isEmpty);
    } finally {
      await db.close();
      await dir.delete(recursive: true);
    }
  });

  test('canonical measurements, preferences and repeated save', () async {
    final db = AppDatabase(NativeDatabase.memory());
    try {
      final repo = OnboardingRepository(db);
      Future<void> save() => repo.complete(
        adult: true,
        nickname: '  Gym member ',
        weightUnit: WeightUnit.lb,
        lengthUnit: LengthUnit.inch,
        weight: 150,
        height: 68,
      );
      await save();
      await save();
      final measurements = await db.select(db.bodyMeasurements).get();
      expect(measurements, hasLength(1));
      expect(measurements.single.weightKg, closeTo(68.0388555, 0.00001));
      final settings = SettingsRepository(db);
      expect(
        await settings.read(SettingsRepository.heightCm),
        closeTo(172.72, 0.00001),
      );
      expect(await settings.read(SettingsRepository.weightUnit), WeightUnit.lb);
      expect((await ProfileRepository(db).read())!.nickname, 'Gym member');
      await settings.write(SettingsRepository.weightUnit, WeightUnit.kg);
      await settings.write(SettingsRepository.lengthUnit, LengthUnit.cm);
      expect(
        (await db.select(db.bodyMeasurements).get()).single.weightKg,
        measurements.single.weightKg,
      );
      expect(
        await settings.read(SettingsRepository.heightCm),
        closeTo(172.72, 0.00001),
      );
    } finally {
      await db.close();
    }
  });

  test('adult requirement, invalid measurement and atomic rollback', () async {
    final db = AppDatabase(NativeDatabase.memory());
    try {
      final repo = OnboardingRepository(db);
      final settings = SettingsRepository(db);
      await repo.markIntroSeen(true);
      await expectLater(
        repo.complete(
          adult: false,
          weightUnit: WeightUnit.kg,
          lengthUnit: LengthUnit.cm,
        ),
        throwsArgumentError,
      );
      await expectLater(
        repo.complete(
          adult: true,
          weightUnit: WeightUnit.kg,
          lengthUnit: LengthUnit.cm,
          weight: double.nan,
        ),
        throwsArgumentError,
      );
      // Fail a late insert, after profile and preferences have been written.
      await db.customStatement(
        "CREATE TRIGGER fail_measurement BEFORE INSERT ON body_measurements BEGIN SELECT RAISE(ABORT,'fixture failure'); END",
      );
      await expectLater(
        repo.complete(
          adult: true,
          weightUnit: WeightUnit.lb,
          lengthUnit: LengthUnit.inch,
          weight: 140,
        ),
        throwsA(anything),
      );
      expect(await ProfileRepository(db).read(), isNull);
      expect(await settings.read(SettingsRepository.weightUnit), WeightUnit.kg);
      expect(await repo.stage(), SetupStage.profile);
      await db.customStatement('DROP TRIGGER fail_measurement');
      await repo.complete(
        adult: true,
        weightUnit: WeightUnit.kg,
        lengthUnit: LengthUnit.cm,
      );
      expect(await repo.stage(), SetupStage.ready);
    } finally {
      await db.close();
    }
  });

  test(
    'completion flag without confirmed profile cannot bypass setup',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        final settings = SettingsRepository(db);
        await settings.write(SettingsRepository.onboardingComplete, true);
        expect(await OnboardingRepository(db).stage(), SetupStage.introduction);
        await ProfileRepository(db).save(adultConfirmed: false);
        expect(await OnboardingRepository(db).stage(), SetupStage.introduction);
      } finally {
        await db.close();
      }
    },
  );
}
