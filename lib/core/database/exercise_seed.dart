import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'app_database.dart';

/// Shared normalization for catalog aliases and user-entered searches.
/// Spaces and punctuation are equivalent; Unicode letters remain searchable.
String normalizeExerciseSearch(String input) => input
    .toLowerCase()
    .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
    .trim();

class ExerciseSeed {
  static const contentKey = 'exercises';
  static const categories = {'strength', 'mobility', 'cardio'};
  static const difficulties = {'beginner', 'intermediate', 'advanced'};
  static const loadModes = {
    'external',
    'bodyweight',
    'assisted',
    'timed',
    'distance',
  };

  static String _string(
    Map<String, dynamic> row,
    String field, {
    int maxLength = 4096,
  }) {
    final value = row[field];
    if (value is! String || value.trim().isEmpty || value.length > maxLength) {
      throw FormatException('Invalid exercise field: $field');
    }
    return value.trim();
  }

  static List<String> _list(Map<String, dynamic> row, String field) {
    final value = row[field];
    if (value is! List ||
        value.any((v) => v is! String || v.trim().isEmpty || v.length > 200)) {
      throw FormatException('Invalid exercise array: $field');
    }
    final strings = value.cast<String>().map((v) => v.trim()).toList();
    if (strings.toSet().length != strings.length) {
      throw FormatException('Duplicate exercise array member: $field');
    }
    return strings;
  }

  /// Atomic, checked content-version upgrade. Stable master IDs survive an
  /// update or retirement; user-created rows, favorites and workout history
  /// are never overwritten or removed.
  static Future<void> apply(AppDatabase db, String source) async {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Exercise manifest must be an object');
    }
    final version = decoded['version'];
    final entries = decoded['exercises'];
    if (version is! int || version < 1 || entries is! List || entries.isEmpty) {
      throw const FormatException('Invalid exercise seed version or entries');
    }
    final digest = sha256.convert(utf8.encode(source)).toString();
    final seenIds = <String>{};
    final seenNames = <String>{};
    final rows = <Map<String, dynamic>>[];
    for (final raw in entries) {
      if (raw is! Map<String, dynamic>) {
        throw const FormatException('Invalid exercise row');
      }
      final id = _string(raw, 'id', maxLength: 120);
      final name = _string(raw, 'name', maxLength: 200);
      final normalized = normalizeExerciseSearch(name);
      final aliases = _list(raw, 'aliases');
      final equipment = _string(raw, 'equipment', maxLength: 120);
      final category = _string(raw, 'category');
      final difficulty = _string(raw, 'difficulty');
      final mode = _string(raw, 'load_mode');
      final primary = _list(raw, 'primary');
      final secondary = _list(raw, 'secondary');
      final instructions = _string(raw, 'instructions');
      final cautions = _string(raw, 'cautions');
      final path = _string(raw, 'asset_path');
      final alt = _string(raw, 'asset_alt');
      final sourceRef = _string(raw, 'source_ref');
      if (!RegExp(r'^exercise_[a-z0-9]+(?:_[a-z0-9]+)*$').hasMatch(id) ||
          normalized.isEmpty ||
          !seenIds.add(id) ||
          !seenNames.add(normalized)) {
        throw FormatException('Invalid or duplicate exercise ID/name: $id');
      }
      if (!categories.contains(category) ||
          !difficulties.contains(difficulty) ||
          !loadModes.contains(mode)) {
        throw FormatException(
          'Invalid category, difficulty, or load mode: $id',
        );
      }
      if (primary.isEmpty ||
          primary.toSet().intersection(secondary.toSet()).isNotEmpty) {
        throw FormatException('Missing or overlapping muscle roles: $id');
      }
      if (!RegExp(r'^assets/[a-zA-Z0-9_./-]+$').hasMatch(path) ||
          path
              .split('/')
              .any(
                (segment) =>
                    segment == '..' || segment == '.' || segment.isEmpty,
              )) {
        throw FormatException('Exercise asset must be a bundled path: $id');
      }
      final normalizedAliases = aliases.map(normalizeExerciseSearch).toList();
      if (normalizedAliases.any((a) => a.isEmpty) ||
          normalizedAliases.toSet().length != normalizedAliases.length) {
        throw FormatException('Invalid or duplicate normalized aliases: $id');
      }
      rows.add({
        'id': id,
        'name': name,
        'search': {normalized, ...normalizedAliases}.join(' '),
        'equipment': equipment,
        'category': category,
        'difficulty': difficulty,
        'load_mode': mode,
        'primary': primary,
        'secondary': secondary,
        'instructions': instructions,
        'cautions': cautions,
        'asset_path': path,
        'asset_alt': alt,
        'source_ref': sourceRef,
      });
    }

    await db.transaction(() async {
      final previous = await (db.select(
        db.seedMetadata,
      )..where((t) => t.contentKey.equals(contentKey))).getSingleOrNull();
      if (previous != null) {
        if (previous.version > version) {
          throw StateError('Exercise seed downgrade rejected');
        }
        if (previous.version == version) {
          if (previous.checksum != digest) {
            throw StateError('Changed exercise seed requires a new version');
          }
          return;
        }
      }

      final equipment = (await db.select(db.equipment).get())
          .map((e) => e.id)
          .toSet();
      final muscles = (await db.select(db.muscleGroups).get())
          .map((m) => m.id)
          .toSet();
      final existingCustom = (await (db.select(
        db.exercises,
      )..where((t) => t.isCustom.equals(1))).get()).map((e) => e.id).toSet();
      for (final row in rows) {
        if (!equipment.contains(row['equipment']) ||
            !muscles.containsAll(row['primary'] as List<String>) ||
            !muscles.containsAll(row['secondary'] as List<String>)) {
          throw FormatException(
            'Unknown exercise taxonomy reference: ${row['id']}',
          );
        }
        if (existingCustom.contains(row['id'])) {
          throw StateError('Master exercise ID collides with a custom record');
        }
      }

      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      final retired =
          (await (db.select(db.exercises)..where(
                    (t) => t.isCustom.equals(0) & t.isArchived.equals(0),
                  ))
                  .get())
              .map((e) => e.id)
              .whereType<String>()
              .where((id) => !seenIds.contains(id))
              .toList();
      if (retired.isNotEmpty) {
        await (db.update(db.exercises)..where((t) => t.id.isIn(retired))).write(
          ExercisesCompanion(isArchived: const Value(1), updatedAt: Value(now)),
        );
      }

      // Upsert rather than REPLACE: REPLACE could delete referenced rows.
      for (final row in rows) {
        final id = row['id'] as String;
        await db
            .into(db.exercises)
            .insertOnConflictUpdate(
              ExercisesCompanion.insert(
                id: Value(id),
                name: row['name'] as String,
                searchText: row['search'] as String,
                equipmentId: Value(row['equipment'] as String),
                category: row['category'] as String,
                difficulty: Value(row['difficulty'] as String),
                loadMode: row['load_mode'] as String,
                instructions: row['instructions'] as String,
                cautions: Value(row['cautions'] as String),
                assetPath: Value(row['asset_path'] as String),
                assetAlt: Value(row['asset_alt'] as String),
                sourceRef: Value(row['source_ref'] as String),
                contentVersion: Value(version),
                isCustom: const Value(0),
                isArchived: const Value(0),
                updatedAt: now,
              ),
            );
        await (db.delete(
          db.exerciseMuscles,
        )..where((t) => t.exerciseId.equals(id))).go();
        for (final role in ['primary', 'secondary']) {
          for (final muscle in row[role] as List<String>) {
            await db
                .into(db.exerciseMuscles)
                .insert(
                  ExerciseMusclesCompanion.insert(
                    exerciseId: id,
                    muscleId: muscle,
                    role: role,
                  ),
                );
          }
        }
      }
      await db
          .into(db.seedMetadata)
          .insertOnConflictUpdate(
            SeedMetadataCompanion.insert(
              contentKey: const Value(contentKey),
              version: version,
              checksum: digest,
              appliedAt: now,
            ),
          );
    });
  }
}
