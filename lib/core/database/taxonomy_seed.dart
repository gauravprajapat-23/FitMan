import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'app_database.dart';

/// Taxonomy only. Exercise/food data and templates are separate reviewed batches.
class TaxonomySeed {
  static const contentKey = 'taxonomy';

  static Future<void> apply(AppDatabase db, String source) async {
    final data = jsonDecode(source) as Map<String, dynamic>;
    final version = data['version'] as int;
    if (version < 1) throw FormatException('Invalid seed version');
    final digest = sha256.convert(utf8.encode(source)).toString();
    final entries = <String, List<Map<String, dynamic>>>{};
    for (final key in ['muscles', 'equipment']) {
      final seenIds = <String>{};
      final seenNames = <String>{};
      final rows = (data[key] as List).cast<Map<String, dynamic>>();
      for (final row in rows) {
        final id = row['id'] as String;
        final name = row['name'] as String;
        if (id.trim().isEmpty ||
            name.trim().isEmpty ||
            !seenIds.add(id) ||
            !seenNames.add(name)) {
          throw const FormatException('Invalid or duplicate taxonomy entry');
        }
      }
      entries[key] = rows;
    }
    await db.transaction(() async {
      final previous = await db
          .customSelect(
            'SELECT version, checksum FROM seed_metadata WHERE content_key = ?',
            variables: [Variable.withString(contentKey)],
          )
          .getSingleOrNull();
      if (previous != null) {
        final oldVersion = previous.read<int>('version');
        if (oldVersion > version) throw StateError('Seed downgrade rejected');
        if (oldVersion == version) {
          if (previous.read<String>('checksum') != digest) {
            throw StateError('Changed seed requires a new version');
          }
          return;
        }
      }
      for (final entry in entries.entries) {
        final table = entry.key == 'muscles' ? 'muscle_groups' : 'equipment';
        for (final row in entry.value) {
          await db.customStatement(
            'INSERT INTO $table(id,name) VALUES (?,?) '
            'ON CONFLICT(id) DO UPDATE SET name=excluded.name',
            [row['id'], row['name']],
          );
        }
      }
      await db.customStatement(
        'INSERT INTO seed_metadata(content_key,version,checksum,applied_at) '
        'VALUES (?,?,?,?) ON CONFLICT(content_key) DO UPDATE SET '
        'version=excluded.version,checksum=excluded.checksum,applied_at=excluded.applied_at',
        [
          contentKey,
          version,
          digest,
          DateTime.now().toUtc().millisecondsSinceEpoch,
        ],
      );
    });
  }
}
