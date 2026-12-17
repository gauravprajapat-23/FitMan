// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/database/app_database.dart';
import '../core/repositories/onboarding_repository.dart';
import '../core/repositories/settings_repository.dart';
import '../features/foundation/home_screen.dart';
import '../features/exercises/exercise_screens.dart';
import '../features/foundation/preferences_screen.dart';
import '../features/foundation/setup_screens.dart';
import 'screen_registry.dart';

ThemeData fitmanTheme(Brightness brightness) => ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF658400),
    brightness: brightness,
  ),
  useMaterial3: true,
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(),
  ),
);

/// Only routes with working screens are exposed. The other locked MVP route
/// identifiers remain in the registry for implementation in later phases.
class FitManShell extends StatefulWidget {
  const FitManShell({
    super.key,
    required this.database,
    required this.initialStage,
  });
  final AppDatabase database;
  final SetupStage initialStage;

  @override
  State<FitManShell> createState() => _FitManShellState();
}

class _FitManShellState extends State<FitManShell> {
  late final ValueNotifier<SetupStage> _stage;
  late final OnboardingRepository _onboarding;
  late final Stream<AppAppearance> _appearance;
  late final GoRouter _router;
  String get _intro => screenRoutes['S02']!;
  String get _setup => screenRoutes['S03']!;
  String get _home => screenRoutes['S04']!;
  String get _settings => screenRoutes['S16']!;

  String _destination(SetupStage stage) => switch (stage) {
    SetupStage.introduction => _intro,
    SetupStage.profile => _setup,
    SetupStage.ready => _home,
  };

  @override
  void initState() {
    super.initState();
    _stage = ValueNotifier(widget.initialStage);
    _onboarding = OnboardingRepository(widget.database);
    _appearance = SettingsRepository(
      widget.database,
    ).watch(SettingsRepository.appearance);
    _router = GoRouter(
      initialLocation: _destination(_stage.value),
      refreshListenable: _stage,
      redirect: (context, state) {
        final path = state.uri.path;
        if (_stage.value != SetupStage.ready) {
          final required = _destination(_stage.value);
          return path == required ? null : required;
        }
        return path == _home ||
                path == _settings ||
                path == '/exercises' ||
                RegExp(r'^/exercise/[^/]+$').hasMatch(path)
            ? null
            : _home;
      },
      routes: [
        GoRoute(
          path: _intro,
          builder: (context, state) => IntroScreen(
            onContinue: () async {
              await _onboarding.markIntroSeen(true);
              if (mounted) _stage.value = SetupStage.profile;
            },
          ),
        ),
        GoRoute(
          path: _setup,
          builder: (context, state) => SetupScreen(
            repository: _onboarding,
            onComplete: () => _stage.value = SetupStage.ready,
            onBack: () async {
              await _onboarding.markIntroSeen(false);
              if (mounted) _stage.value = SetupStage.introduction;
            },
          ),
        ),
        GoRoute(
          path: screenRoutes['S08']!,
          builder: (context, state) => ExerciseLibraryScreen(
            database: widget.database,
            onOpen: (id) =>
                context.push('/exercise/${Uri.encodeComponent(id)}'),
          ),
        ),
        GoRoute(
          path: screenRoutes['S09']!,
          builder: (context, state) => ExerciseDetailScreen(
            database: widget.database,
            id: state.pathParameters['id']!,
          ),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => PopScope(
            canPop: shell.currentIndex == 0,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop && shell.currentIndex != 0) shell.goBranch(0);
            },
            child: Scaffold(
              body: shell,
              bottomNavigationBar: NavigationBar(
                selectedIndex: shell.currentIndex,
                onDestinationSelected: (index) => shell.goBranch(index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: _home,
                  builder: (context, state) => HomeScreen(
                    database: widget.database,
                    onProfile: () => context.go(_settings),
                    onExercises: () => context.push('/exercises'),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: _settings,
                  builder: (context, state) =>
                      PreferencesScreen(database: widget.database),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _stage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<AppAppearance>(
    stream: _appearance,
    builder: (context, snapshot) => MaterialApp.router(
      title: 'FitMan',
      debugShowCheckedModeBanner: false,
      theme: fitmanTheme(Brightness.light),
      darkTheme: fitmanTheme(Brightness.dark),
      themeMode: switch (snapshot.data) {
        AppAppearance.light => ThemeMode.light,
        AppAppearance.dark => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      routerConfig: _router,
    ),
  );
}
