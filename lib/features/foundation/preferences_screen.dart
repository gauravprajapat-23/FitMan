// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../../core/database/app_database.dart';
import '../../core/repositories/profile_repository.dart';
import '../../core/repositories/settings_repository.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key, required this.database});
  final AppDatabase database;

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  late final SettingsRepository repo;
  late Stream<UserProfile?> _profile;
  @override
  void initState() {
    super.initState();
    repo = SettingsRepository(widget.database);
    _profile = ProfileRepository(widget.database).watch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ListView(
          key: const PageStorageKey('preferences-scroll'),
          padding: const EdgeInsets.all(20),
          children: [
            StreamBuilder<UserProfile?>(
              stream: _profile,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return TextButton(
                    onPressed: () => setState(
                      () =>
                          _profile = ProfileRepository(widget.database).watch(),
                    ),
                    child: const Text('Retry profile'),
                  );
                }
                if (!snapshot.hasData) return const LinearProgressIndicator();
                final profile = snapshot.data!;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.person_outline, size: 36),
                        const SizedBox(height: 12),
                        Text(
                          profile.nickname ?? 'Your profile',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        if (profile.experience != null)
                          Text(profile.experience!),
                        if (profile.goal != null) Text(profile.goal!),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Text('Preferences', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _Preference(
              repo: repo,
              setting: SettingsRepository.appearance,
              title: 'Appearance',
              options: AppAppearance.values,
              label: (v) => v.name,
            ),
            const SizedBox(height: 16),
            _Preference(
              repo: repo,
              setting: SettingsRepository.weightUnit,
              title: 'Weight unit',
              options: WeightUnit.values,
              label: (v) => v.name,
            ),
            const SizedBox(height: 16),
            _Preference(
              repo: repo,
              setting: SettingsRepository.lengthUnit,
              title: 'Length unit',
              options: LengthUnit.values,
              label: (v) => v == LengthUnit.cm ? 'cm' : 'in',
            ),
            const SizedBox(height: 24),
            const ListTile(
              leading: Icon(Icons.lock_outline),
              title: Text('Local storage'),
              subtitle: Text(
                'Your journal is saved on this device. No account required.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Preference<T extends Enum> extends StatefulWidget {
  const _Preference({
    required this.repo,
    required this.setting,
    required this.title,
    required this.options,
    required this.label,
  });
  final SettingsRepository repo;
  final Setting<T> setting;
  final String title;
  final List<T> options;
  final String Function(T) label;
  @override
  State<_Preference<T>> createState() => _PreferenceState<T>();
}

class _PreferenceState<T extends Enum> extends State<_Preference<T>> {
  late Stream<T> _stream;
  bool _saving = false;
  String? _error;
  @override
  void initState() {
    super.initState();
    _stream = widget.repo.watch(widget.setting);
  }

  Future<void> _save(T value) async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repo.write(widget.setting, value);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not save. Select again to retry.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<T>(
    stream: _stream,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return TextButton(
          onPressed: () =>
              setState(() => _stream = widget.repo.watch(widget.setting)),
          child: Text('Retry ${widget.title}'),
        );
      }
      if (!snapshot.hasData) return const LinearProgressIndicator();
      return InputDecorator(
        decoration: InputDecoration(labelText: widget.title, errorText: _error),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            isExpanded: true,
            value: snapshot.data,
            items: widget.options
                .map(
                  (v) =>
                      DropdownMenuItem(value: v, child: Text(widget.label(v))),
                )
                .toList(),
            onChanged: _saving
                ? null
                : (value) {
                    if (value != null) _save(value);
                  },
          ),
        ),
      );
    },
  );
}
