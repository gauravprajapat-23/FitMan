// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import '../../core/database/app_database.dart';
import '../../core/repositories/profile_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.database,
    required this.onProfile,
    required this.onExercises,
  });
  final AppDatabase database;
  final VoidCallback onProfile;
  final VoidCallback onExercises;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Stream<UserProfile?> _profile;
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() => _profile = ProfileRepository(widget.database).watch();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('FitMan'),
      actions: [
        IconButton(
          onPressed: widget.onProfile,
          icon: const Icon(Icons.account_circle_outlined),
          tooltip: 'Profile and preferences',
        ),
      ],
    ),
    body: SafeArea(
      child: StreamBuilder<UserProfile?>(
        stream: _profile,
        builder: (context, snapshot) {
          if (snapshot.hasError ||
              (snapshot.connectionState == ConnectionState.active &&
                  snapshot.data == null)) {
            return _ReadError(onRetry: () => setState(_loadProfile));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final profile = snapshot.data!;
          return ListView(
            key: const PageStorageKey('home-scroll'),
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                profile.nickname == null
                    ? 'Welcome to FitMan'
                    : 'Hi, ${profile.nickname}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              const Text('Your training journal'),
              const SizedBox(height: 24),
              if (profile.goal != null) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your goal',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(profile.goal!),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              FilledButton.icon(
                onPressed: widget.onExercises,
                icon: const Icon(Icons.fitness_center),
                label: const Text('Exercise library'),
              ),
              const SizedBox(height: 20),
              _Activity(database: widget.database),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: widget.onProfile,
                icon: const Icon(Icons.tune),
                label: const Text('Profile and preferences'),
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _Activity extends StatefulWidget {
  const _Activity({required this.database});
  final AppDatabase database;

  @override
  State<_Activity> createState() => _ActivityState();
}

class _ActivityState extends State<_Activity> {
  late Stream<List<WorkoutSession>> _sessions;
  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _sessions =
        (widget.database.select(widget.database.workoutSessions)
              ..where((row) => row.status.equals('completed'))
              ..orderBy([(row) => OrderingTerm.desc(row.startedAt)])
              ..limit(5))
            .watch();
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<WorkoutSession>>(
    stream: _sessions,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Could not read workout history.'),
                TextButton(
                  onPressed: () => setState(_load),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
      }
      if (!snapshot.hasData) {
        return const Center(child: CircularProgressIndicator());
      }
      final sessions = snapshot.data!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent workouts',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (sessions.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.fitness_center,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No workouts logged yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Completed workouts will appear here. Workout logging is not enabled in this foundation build.',
                    ),
                  ],
                ),
              ),
            )
          else
            ...sessions.map(
              (session) => Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(session.titleSnapshot),
                  subtitle: Text(
                    '${session.localDate} · ${session.elapsedSeconds ~/ 60} min',
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _ReadError extends StatelessWidget {
  const _ReadError({required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Could not read your profile. Your records have not been reset.',
          ),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    ),
  );
}
