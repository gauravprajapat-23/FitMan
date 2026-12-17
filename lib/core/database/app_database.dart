import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(include: {'schema.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor executor) : super(executor);

  static Future<AppDatabase> open() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, 'fitman.sqlite'));
    final database = AppDatabase(
      NativeDatabase.createInBackground(
        file,
        setup: (db) {
          db.execute('PRAGMA foreign_keys = ON');
          db.execute('PRAGMA busy_timeout = 5000');
          db.execute('PRAGMA journal_mode = WAL');
        },
      ),
    );
    try {
      await database.customSelect('SELECT 1').getSingle();
      return database;
    } catch (_) {
      await database.close();
      rethrow;
    }
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await transaction(() async {
        await m.createAll();
        await customStatement(
          "CREATE UNIQUE INDEX IF NOT EXISTS one_live_session ON workout_sessions((1)) WHERE status IN ('active','paused')",
        );
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS goal_one_active ON fitness_goals(metric) WHERE active=1',
        );
      });
    },
    onUpgrade: (m, from, to) async {
      // Explicit migrations must be shipped before increasing schemaVersion.
      throw StateError('Unsupported database migration: $from to $to');
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      final failures = await customSelect('PRAGMA foreign_key_check').get();
      if (failures.isNotEmpty) {
        throw StateError('Database integrity verification failed.');
      }
    },
  );
}
