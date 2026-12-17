// Flutter Material compatibility layer is retained for the supported SDK range.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/database/app_database.dart';
import 'core/database/taxonomy_seed.dart';
import 'core/repositories/repositories.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: FitManApp()));
}

class FitManApp extends StatefulWidget {
  const FitManApp({super.key});
  @override
  State<FitManApp> createState() => _FitManAppState();
}

class _FitManAppState extends State<FitManApp> {
  AppDatabase? _database;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    AppDatabase? candidate;
    try {
      candidate = await AppDatabase.open();
      await TaxonomySeed.apply(
        candidate,
        await rootBundle.loadString('assets/catalog/taxonomy.json'),
      );
      if (!mounted) {
        await candidate.close();
        return;
      }
      _database = candidate;
      setState(() => _loading = false);
    } catch (_) {
      await candidate?.close();
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = true;
        });
      }
    }
  }

  @override
  void dispose() {
    _database?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = MaterialApp(
      title: 'FitMan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF536B00)),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB6F500),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.fitness_center, size: 56),
                  const SizedBox(height: 16),
                  Text(
                    'FitMan',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 24),
                  if (_loading) ...[
                    const Center(child: CircularProgressIndicator()),
                    const SizedBox(height: 16),
                    const Text(
                      'Preparing local storage…',
                      textAlign: TextAlign.center,
                    ),
                  ] else if (_failed) ...[
                    const Text(
                      'Local storage could not be opened. Your records have not been reset.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _initialize,
                      child: const Text('Retry'),
                    ),
                  ] else ...[
                    const Text(
                      'Local storage is ready.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Development foundation — onboarding and workout features are not available in this build.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final database = _database;
    return database == null
        ? app
        : ProviderScope(
            overrides: [databaseProvider.overrideWithValue(database)],
            child: app,
          );
  }
}
