import 'package:drift/native.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/database/exercise_bundle.dart';
import 'package:fitman/core/database/taxonomy_seed.dart';
import 'package:fitman/core/repositories/exercise_repository.dart';
import 'package:fitman/features/exercises/exercise_screens.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _waitFor(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 80; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    if (finder.evaluate().isNotEmpty) {
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump();
      if (finder.evaluate().isNotEmpty) return;
    }
  }
  expect(finder, findsWidgets);
}

Future<void> _unmountAndClose(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.runAsync(() => db.close());
}

void main() {
  testWidgets('offline search, detail, favorites, and picker callback', (
    tester,
  ) async {
    late AppDatabase db;
    late String id;
    await tester.runAsync(() async {
      db = AppDatabase(NativeDatabase.memory());
      await db.customStatement(
        "INSERT INTO muscle_groups(id,name) VALUES('muscle_chest','Chest')",
      );
      await db.customStatement(
        "INSERT INTO equipment(id,name) VALUES('equipment_bodyweight','Bodyweight')",
      );
      id = await ExerciseRepository(db).createCustom(
        name: 'Synthetic push',
        equipmentId: 'equipment_bodyweight',
        muscleId: 'muscle_chest',
        instructions: 'Synthetic test instructions',
        cautions: 'Synthetic test caution',
      );
    });

    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    String? picked;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => ExerciseLibraryScreen(
            database: db,
            onPick: (value) => picked = value,
            onOpen: (value) => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ExerciseDetailScreen(
                  database: db,
                  id: value,
                  onPick: (value) => picked = value,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await _waitFor(tester, find.text('1 loaded'));
    await tester.enterText(find.byType(TextField), 'not-found');
    await _waitFor(
      tester,
      find.text('No matching exercises. Try changing your filters.'),
    );
    await tester.tap(find.byTooltip('Clear search'));
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await _waitFor(tester, find.text('1 loaded'));
    await tester.scrollUntilVisible(
      find.text('Synthetic push'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Synthetic push'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Synthetic push'));
    await _waitFor(tester, find.text('Exercise details'));
    await _waitFor(tester, find.text('Synthetic push'));
    await _waitFor(tester, find.byTooltip('Add favorite'));
    await tester.tap(find.byTooltip('Add favorite'));
    await _waitFor(tester, find.byTooltip('Remove favorite'));
    await tester.scrollUntilVisible(
      find.text('Synthetic test instructions'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Synthetic test instructions'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Select exercise'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Select exercise'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select exercise'));
    expect(picked, id);
    await tester.pageBack();
    await _waitFor(tester, find.text('Exercise library'));
    await tester.scrollUntilVisible(
      find.text('Favorites only'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Favorites only'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorites only'));
    await _waitFor(tester, find.text('1 loaded'));
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      expect(await ExerciseRepository(db).isFavorite(id), isTrue);
    });
    await _unmountAndClose(tester, db);
  });

  testWidgets('master detail exposes bundled artwork and draft review status', (
    tester,
  ) async {
    late AppDatabase db;
    late Exercise exercise;
    await tester.runAsync(() async {
      db = AppDatabase(NativeDatabase.memory());
      await TaxonomySeed.apply(
        db,
        await rootBundle.loadString('assets/catalog/taxonomy.json'),
      );
      await ExerciseBundle.apply(db, rootBundle);
      exercise = (await ExerciseRepository(db).search()).first;
    });
    await tester.pumpWidget(
      MaterialApp(
        home: ExerciseDetailScreen(database: db, id: exercise.id!),
      ),
    );
    await _waitFor(tester, find.byType(Image));
    final image = tester.widget<Image>(find.byType(Image));
    expect(image.semanticLabel, exercise.assetAlt);
    expect((image.image as AssetImage).assetName, exercise.assetPath);
    expect(
      find.text('Equipment illustration — not a movement demonstration.'),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.text('Draft guidance — not independently reviewed'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text('Draft guidance — not independently reviewed'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await _unmountAndClose(tester, db);
  });

  testWidgets('missing exercise displays a recoverable empty state', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    await tester.pumpWidget(
      MaterialApp(
        home: ExerciseDetailScreen(database: db, id: 'missing'),
      ),
    );
    await _waitFor(tester, find.text('Exercise not found.'));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    var closed = false;
    final closing = db.close().then((_) => closed = true);
    for (var i = 0; i < 80 && !closed; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(closed, isTrue);
    await closing;
  });
}
