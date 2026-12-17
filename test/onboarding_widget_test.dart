// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:fitman/app/fitman_shell.dart';
import 'package:fitman/core/database/app_database.dart';
import 'package:fitman/core/repositories/onboarding_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Drift's asynchronous work must be allowed to finish on the real event loop.
Future<void> waitFor(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 100; i++) {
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

void main() {
  testWidgets(
    'skip, explicit back, adult gate and minimal setup at 200% text',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(
        FitManShell(database: db, initialStage: SetupStage.introduction),
      );
      await waitFor(tester, find.text('Skip'));
      // Direct route attempt is guarded.
      GoRouter.of(tester.element(find.text('Skip'))).go('/exercises');
      await tester.pumpAndSettle();
      expect(find.text('Skip'), findsOneWidget);
      await tester.tap(find.text('Skip'));
      await waitFor(tester, find.text('Your profile'));
      await tester.tap(find.byTooltip('Back to introduction'));
      await waitFor(tester, find.text('Skip'));
      await tester.tap(find.text('Skip'));
      await waitFor(tester, find.text('Your profile'));
      await tester.scrollUntilVisible(
        find.text('Finish setup'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Finish setup'));
      await tester.pump();
      expect(
        find.text('Confirm that you are 18 or older to continue.'),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.text('I am 18 or older'),
        -300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('I am 18 or older'));
      await tester.scrollUntilVisible(
        find.text('Finish setup'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Finish setup'));
      await waitFor(tester, find.text('Welcome to FitMan'));
      expect(find.text('Skip'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      var closed = false;
      final closing = db.close().then((_) => closed = true);
      for (var i = 0; !closed && i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(closed, isTrue);
      await closing;
    },
  );

  testWidgets(
    'completed profile routes to home, tab preferences and reactive theme',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());

      await tester.pumpWidget(
        FitManShell(database: db, initialStage: SetupStage.introduction),
      );
      await waitFor(tester, find.text('Skip'));
      await tester.tap(find.text('Skip'));
      await waitFor(tester, find.text('Your profile'));
      await tester.tap(find.text('I am 18 or older'));
      await tester.enterText(find.byType(TextFormField).first, 'Alex');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.scrollUntilVisible(
        find.text('Finish setup'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Finish setup'));
      await waitFor(tester, find.text('Hi, Alex'));
      await waitFor(tester, find.text('No workouts logged yet'));
      GoRouter.of(tester.element(find.text('Hi, Alex'))).go('/onboarding');
      await tester.pumpAndSettle();
      expect(find.text('Hi, Alex'), findsOneWidget);
      await tester.tap(find.widgetWithText(NavigationDestination, 'Profile'));
      await waitFor(tester, find.text('Preferences'));
      await waitFor(tester, find.text('system'));
      await tester.tap(find.text('system'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('dark').last);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      expect(
        Theme.of(tester.element(find.text('Preferences'))).brightness,
        Brightness.dark,
      );
      await tester.binding.handlePopRoute();
      await waitFor(tester, find.text('Hi, Alex'));

      // The dashboard must display a real inserted record, not a sample.
      final fixture = WorkoutSessionsCompanion.insert(
        id: const Value('fixture-session'),
        titleSnapshot: 'Synthetic session',
        status: 'completed',
        startedAt: 1,
        endedAt: const Value(60001),
        localDate: '2026-12-18',
        offsetMinutes: 0,
        elapsedSeconds: const Value(60),
        checkpointAt: 60001,
        updatedAt: 60001,
      );
      final insert = db.into(db.workoutSessions).insert(fixture);
      await waitFor(tester, find.text('Synthetic session'));
      await insert;
      expect(find.text('No workouts logged yet'), findsNothing);
      await tester.tap(find.widgetWithText(FilledButton, 'Exercise library'));
      await waitFor(
        tester,
        find.text('No matching exercises. Try changing your filters.'),
      );
      expect(find.text('Exercise library'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await waitFor(tester, find.text('Hi, Alex'));
      await tester.pumpWidget(const SizedBox.shrink());
      var closed = false;
      final closing = db.close().then((_) => closed = true);
      for (var i = 0; !closed && i < 100; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(closed, isTrue);
      await closing;
    },
  );
}
