import 'dart:io';

import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/database/exercise_bundle.dart';
import 'package:fitman/core/database/taxonomy_seed.dart';
import 'package:fitman/core/repositories/exercise_repository.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'bundled 150-record seed, checksum assets, paging and persistence',
    () async {
      final dir = await Directory.systemTemp.createTemp('fitman-catalog-');
      final file = File('${dir.path}/catalog.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      try {
        await TaxonomySeed.apply(
          db,
          await rootBundle.loadString('assets/catalog/taxonomy.json'),
        );
        await ExerciseBundle.apply(db, rootBundle);
        await ExerciseBundle.apply(db, rootBundle);
        final repo = ExerciseRepository(db);
        final all = await repo.search(limit: 200);
        expect(all, hasLength(150));
        final paged = [
          for (var i = 0; i < 150; i += 40)
            ...await repo.search(offset: i, limit: 40),
        ];
        expect(paged.map((e) => e.id), all.map((e) => e.id));
        final dumbbells = await repo.search(
          equipmentId: 'equipment_dumbbell',
          muscleId: 'muscle_chest',
          category: 'strength',
          limit: 200,
        );
        expect(dumbbells, isNotEmpty);
        final favorite = dumbbells.first.id!;
        await repo.setFavorite(favorite, true);
        final timer = Stopwatch()..start();
        for (var i = 0; i < 30; i++) {
          await repo.search(query: 'press', limit: 40);
        }
        timer.stop();
        // Diagnostic only, not a device-performance or production SLA claim.
        // ignore: avoid_print
        print('30 host catalog queries: ${timer.elapsedMilliseconds}ms');
        await db.close();
        db = AppDatabase(NativeDatabase(file));
        expect(await ExerciseRepository(db).isFavorite(favorite), isTrue);
        expect(await ExerciseRepository(db).search(limit: 200), hasLength(150));
      } finally {
        await db.close();
        await dir.delete(recursive: true);
      }
    },
  );
}
