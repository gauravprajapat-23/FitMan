import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/app_database.dart';

enum WeightUnit { kg, lb }

enum LengthUnit { cm, inch }

enum AppAppearance { system, light, dark }

class Setting<T> {
  const Setting(this.key, this.defaultValue, this._encode, this._decode);
  final String key;
  final T defaultValue;
  final Object? Function(T) _encode;
  final T Function(Object?) _decode;
}

T _enum<T extends Enum>(List<T> values, Object? input, T fallback) =>
    values.where((v) => v.name == input).firstOrNull ?? fallback;

class SettingsRepository {
  SettingsRepository(this._db, {DateTime Function()? now})
    : _now = now ?? DateTime.now;
  final AppDatabase _db;
  final DateTime Function() _now;

  static final weightUnit = Setting<WeightUnit>(
    'units.weight',
    WeightUnit.kg,
    (v) => v.name,
    (v) => _enum(WeightUnit.values, v, WeightUnit.kg),
  );
  static final lengthUnit = Setting<LengthUnit>(
    'units.length',
    LengthUnit.cm,
    (v) => v.name,
    (v) => _enum(LengthUnit.values, v, LengthUnit.cm),
  );
  static final appearance = Setting<AppAppearance>(
    'appearance',
    AppAppearance.system,
    (v) => v.name,
    (v) => _enum(AppAppearance.values, v, AppAppearance.system),
  );
  static final introSeen = Setting<bool>(
    'onboarding.intro_seen',
    false,
    (v) => v,
    (v) => v is bool ? v : false,
  );
  static final heightCm = Setting<double?>(
    'profile.height_cm',
    null,
    (v) => v,
    (v) => v is num && v.isFinite && v > 0 ? v.toDouble() : null,
  );
  static final onboardingComplete = Setting<bool>(
    'onboarding.complete',
    false,
    (v) => v,
    (v) => v is bool ? v : false,
  );

  T _parse<T>(Setting<T> setting, AppSetting? row) {
    if (row == null) return setting.defaultValue;
    try {
      return setting._decode(jsonDecode(row.valueJson));
    } on FormatException {
      return setting.defaultValue;
    }
  }

  Future<T> read<T>(Setting<T> setting) async => _parse(
    setting,
    await (_db.select(
      _db.appSettings,
    )..where((row) => row.key.equals(setting.key))).getSingleOrNull(),
  );

  Stream<T> watch<T>(Setting<T> setting) =>
      (_db.select(_db.appSettings)..where((row) => row.key.equals(setting.key)))
          .watchSingleOrNull()
          .map((row) => _parse(setting, row))
          .distinct();

  Future<void> write<T>(Setting<T> setting, T value) async {
    await _db
        .into(_db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: Value(setting.key),
            valueJson: jsonEncode(setting._encode(value)),
            updatedAt: _now().toUtc().millisecondsSinceEpoch,
          ),
        );
  }
}
