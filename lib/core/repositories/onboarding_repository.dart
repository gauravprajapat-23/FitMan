import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../units/units.dart';
import 'profile_repository.dart';
import 'settings_repository.dart';

enum SetupStage { introduction, profile, ready }

class OnboardingRepository {
  OnboardingRepository(this.db, {DateTime Function()? now})
    : _now = now ?? DateTime.now;
  final AppDatabase db;
  final DateTime Function() _now;

  Future<SetupStage> stage() async {
    final settings = SettingsRepository(db);
    final profile = await ProfileRepository(db).read();
    if (await settings.read(SettingsRepository.onboardingComplete) &&
        profile?.adultConfirmed == 1) {
      return SetupStage.ready;
    }
    return await settings.read(SettingsRepository.introSeen)
        ? SetupStage.profile
        : SetupStage.introduction;
  }

  Future<void> markIntroSeen(bool seen) =>
      SettingsRepository(db).write(SettingsRepository.introSeen, seen);

  /// Profile, preferences, optional baseline measurement and completion flag
  /// commit together. Repeated completion is a no-op, not a duplicate log.
  Future<void> complete({
    required bool adult,
    String? nickname,
    TrainingExperience? experience,
    String? goal,
    required WeightUnit weightUnit,
    required LengthUnit lengthUnit,
    double? weight,
    double? height,
  }) async {
    if (!adult) throw ArgumentError('Adult confirmation is required');
    double? positive(double? value) {
      if (value == null) return null;
      if (!value.isFinite || value <= 0) {
        throw ArgumentError('Measurements must be finite and positive');
      }
      return value;
    }

    final w = positive(weight);
    final h = positive(height);
    final kg = positive(
      w == null
          ? null
          : weightUnit == WeightUnit.lb
          ? Units.lbToKg(w)
          : w,
    );
    final cm = positive(
      h == null
          ? null
          : lengthUnit == LengthUnit.inch
          ? Units.inToCm(h)
          : h,
    );
    await db.transaction(() async {
      if (await stage() == SetupStage.ready) return;
      final now = _now();
      final settings = SettingsRepository(db, now: () => now);
      await ProfileRepository(db, now: () => now).save(
        adultConfirmed: true,
        nickname: nickname,
        experience: experience,
        goal: goal,
      );
      await settings.write(SettingsRepository.weightUnit, weightUnit);
      await settings.write(SettingsRepository.lengthUnit, lengthUnit);
      await settings.write(SettingsRepository.heightCm, cm);
      if (kg != null) {
        final date = LocalEventDate.capture(now);
        await db
            .into(db.bodyMeasurements)
            .insert(
              BodyMeasurementsCompanion.insert(
                id: const Value('onboarding-baseline'),
                measuredAt: date.utcMilliseconds,
                localDate: date.localDate,
                offsetMinutes: date.offsetMinutes,
                weightKg: Value(kg),
                updatedAt: date.utcMilliseconds,
              ),
            );
      }
      await settings.write(SettingsRepository.introSeen, true);
      await settings.write(SettingsRepository.onboardingComplete, true);
    });
  }
}
