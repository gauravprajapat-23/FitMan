// Flutter Material compatibility layer is retained for the supported SDK range.
import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/database/app_database.dart';
import '../../core/repositories/exercise_repository.dart';

String _label(String value) => value.isEmpty
    ? ''
    : '${value[0].toUpperCase()}${value.substring(1).replaceAll('_', ' ')}';

class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({
    super.key,
    required this.database,
    required this.onOpen,
    this.onPick,
  });

  final AppDatabase database;
  final void Function(String) onOpen;
  final void Function(String)? onPick;

  @override
  State<ExerciseLibraryScreen> createState() => _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  static const _pageSize = 40;
  final _search = TextEditingController();
  late final ExerciseRepository _repo;
  List<MuscleGroup> _muscles = [];
  List<EquipmentData> _equipment = [];
  List<Exercise> _items = [];
  Set<String> _favorites = {};
  String _muscle = '';
  String _equipmentId = '';
  String _category = '';
  bool _favoritesOnly = false;
  bool _metadataReady = false;
  bool _loading = true;
  bool _more = false;
  bool _failed = false;
  bool _wasCurrent = true;
  final Set<String> _savingFavorites = {};
  Timer? _debounce;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _repo = ExerciseRepository(widget.database);
    unawaited(_loadMetadata());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh when a nested details page returns to the library so favorites
    // edited there are reflected without losing the user's filters.
    final current = ModalRoute.of(context)?.isCurrent ?? true;
    if (current && !_wasCurrent && _metadataReady) {
      if (_favoritesOnly) {
        unawaited(_loadPage());
      } else {
        unawaited(_refreshFavorites());
      }
    }
    _wasCurrent = current;
  }

  @override
  void dispose() {
    _request++;
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _loadMetadata() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final muscles = await _repo.muscles();
      final equipment = await _repo.equipment();
      if (!mounted) return;
      setState(() {
        _muscles = muscles;
        _equipment = equipment;
        _metadataReady = true;
      });
      await _loadPage();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  Future<void> _refreshFavorites() async {
    final ticket = _request;
    try {
      final favorites = await _repo.favoriteIds();
      if (mounted && ticket == _request) {
        setState(() => _favorites = favorites);
      }
    } catch (_) {
      if (mounted && ticket == _request) {
        setState(() => _failed = true);
      }
    }
  }

  Future<void> _loadPage({bool append = false}) async {
    if (append && (_loading || !_more)) return;
    final ticket = ++_request;
    final offset = append ? _items.length : 0;
    setState(() {
      _loading = true;
      _failed = false;
      if (!append) {
        _items = [];
        _more = false;
      }
    });
    try {
      final rows = await _repo.search(
        query: _search.text,
        muscleId: _muscle.isEmpty ? null : _muscle,
        equipmentId: _equipmentId.isEmpty ? null : _equipmentId,
        category: _category.isEmpty ? null : _category,
        favoritesOnly: _favoritesOnly,
        limit: _pageSize,
        offset: offset,
      );
      final favorites = await _repo.favoriteIds();
      if (!mounted || ticket != _request) return;
      setState(() {
        _items = [..._items, ...rows];
        _favorites = favorites;
        _more = rows.length == _pageSize;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || ticket != _request) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  void _changed({bool debounce = false}) {
    _debounce?.cancel();
    _request++;
    if (!_metadataReady) return;
    if (debounce) {
      setState(() {
        _loading = true;
        _failed = false;
        _more = false;
        _items = [];
      });
      _debounce = Timer(
        const Duration(milliseconds: 250),
        () => unawaited(_loadPage()),
      );
    } else {
      unawaited(_loadPage());
    }
  }

  void _clear() {
    _search.clear();
    setState(() {
      _muscle = '';
      _equipmentId = '';
      _category = '';
      _favoritesOnly = false;
    });
    _changed();
  }

  Future<void> _toggle(String id) async {
    if (_savingFavorites.contains(id)) return;
    final desired = !_favorites.contains(id);
    setState(() => _savingFavorites.add(id));
    try {
      await _repo.setFavorite(id, desired);
      if (!mounted) return;
      setState(() {
        if (desired) {
          _favorites.add(id);
        } else {
          _favorites.remove(id);
        }
      });
      // Offsets have changed; restart paging rather than risk skipping a row.
      if (_favoritesOnly) await _loadPage();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save favorite. Retry.')),
        );
      }
    } finally {
      if (mounted) setState(() => _savingFavorites.remove(id));
    }
  }

  Future<void> _create() async {
    final id = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _CustomExerciseSheet(
        repository: _repo,
        muscles: _muscles,
        equipment: _equipment,
      ),
    );
    if (!mounted || id == null) return;
    _clear();
    widget.onOpen(id);
  }

  Widget _filter(
    String label,
    String selected,
    List<DropdownMenuItem<String>> options,
    ValueChanged<String> onChange,
  ) => InputDecorator(
    decoration: InputDecoration(labelText: label),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        isExpanded: true,
        value: selected,
        items: [
          const DropdownMenuItem(value: '', child: Text('All')),
          ...options,
        ],
        onChanged: _metadataReady
            ? (value) {
                if (value == null) return;
                setState(() => onChange(value));
                _changed();
              }
            : null,
      ),
    ),
  );

  String _equipmentName(String? id) =>
      _equipment.where((e) => e.id == id).firstOrNull?.name ?? 'No equipment';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Exercise library'),
      actions: [
        IconButton(
          onPressed: _metadataReady ? _create : null,
          tooltip: 'Create custom exercise',
          icon: const Icon(Icons.add_circle_outline),
        ),
      ],
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        key: const PageStorageKey('exercise-library-scroll'),
        children: [
          TextField(
            controller: _search,
            decoration: InputDecoration(
              labelText: 'Search exercises',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                tooltip: 'Clear search',
                onPressed: () {
                  _search.clear();
                  _changed();
                },
              ),
            ),
            onChanged: (_) => _changed(debounce: true),
          ),
          const SizedBox(height: 16),
          _filter('Muscle group', _muscle, [
            for (final m in _muscles)
              if (m.id != null)
                DropdownMenuItem(value: m.id!, child: Text(m.name)),
          ], (value) => _muscle = value),
          const SizedBox(height: 12),
          _filter('Equipment', _equipmentId, [
            for (final e in _equipment)
              if (e.id != null)
                DropdownMenuItem(value: e.id!, child: Text(e.name)),
          ], (value) => _equipmentId = value),
          const SizedBox(height: 12),
          _filter('Category', _category, [
            for (final c in ['strength', 'mobility', 'cardio'])
              DropdownMenuItem(value: c, child: Text(_label(c))),
          ], (value) => _category = value),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              FilterChip(
                label: const Text('Favorites only'),
                selected: _favoritesOnly,
                onSelected: _metadataReady
                    ? (value) {
                        setState(() => _favoritesOnly = value);
                        _changed();
                      }
                    : null,
              ),
              TextButton(onPressed: _clear, child: const Text('Clear filters')),
            ],
          ),
          const SizedBox(height: 8),
          if (_metadataReady && _items.isNotEmpty)
            Text(
              '${_items.length} loaded',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          for (final item in _items)
            if (item.id case final String id)
              Card(
                child: ListTile(
                  leading: Icon(
                    item.isCustom == 1 ? Icons.edit_note : Icons.fitness_center,
                  ),
                  title: Text(item.name),
                  subtitle: Text(
                    [
                      _equipmentName(item.equipmentId),
                      _label(item.category),
                      if (item.isCustom == 1) 'Custom',
                    ].join(' · '),
                  ),
                  onTap: () => widget.onOpen(id),
                  trailing: Wrap(
                    children: [
                      IconButton(
                        tooltip: _favorites.contains(id)
                            ? 'Remove ${item.name} from favorites'
                            : 'Favorite ${item.name}',
                        onPressed: _savingFavorites.contains(id)
                            ? null
                            : () => _toggle(id),
                        icon: Icon(
                          _favorites.contains(id)
                              ? Icons.star
                              : Icons.star_border,
                        ),
                      ),
                      if (widget.onPick != null)
                        IconButton(
                          tooltip: 'Select ${item.name}',
                          onPressed: () => widget.onPick!(id),
                          icon: const Icon(Icons.check_circle_outline),
                        ),
                    ],
                  ),
                ),
              ),
          if (_loading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_failed)
            _ExerciseError(
              text: 'Could not load exercises from your device.',
              retry: () => _metadataReady ? _loadPage() : _loadMetadata(),
            )
          else if (_items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'No matching exercises. Try changing your filters.',
                ),
              ),
            )
          else if (_more)
            OutlinedButton(
              onPressed: () => _loadPage(append: true),
              child: const Text('Load more'),
            ),
        ],
      ),
    ),
  );
}

class ExerciseDetailScreen extends StatefulWidget {
  const ExerciseDetailScreen({
    super.key,
    required this.database,
    required this.id,
    this.onPick,
  });
  final AppDatabase database;
  final String id;
  final void Function(String)? onPick;

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  late final ExerciseRepository _repo;
  Exercise? _exercise;
  List<ExerciseMuscle> _links = [];
  Map<String, String> _muscles = {};
  String? _equipment;
  bool _favorite = false;
  bool _saving = false;
  bool _loading = true;
  bool _failed = false;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _repo = ExerciseRepository(widget.database);
    unawaited(_load());
  }

  @override
  void didUpdateWidget(covariant ExerciseDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id) unawaited(_load());
  }

  Future<void> _load() async {
    final ticket = ++_request;
    setState(() {
      _loading = true;
      _failed = false;
      _exercise = null;
    });
    try {
      final item = await _repo.detail(widget.id);
      if (!mounted || ticket != _request) return;
      if (item == null) {
        setState(() => _loading = false);
        return;
      }
      final links = await _repo.muscleLinks(widget.id);
      final muscles = await _repo.muscles();
      final equipment = await _repo.equipment();
      final favorite = await _repo.isFavorite(widget.id);
      if (!mounted || ticket != _request) return;
      setState(() {
        _exercise = item;
        _links = links;
        _muscles = {
          for (final m in muscles)
            if (m.id != null) m.id!: m.name,
        };
        _equipment = equipment
            .where((e) => e.id == item.equipmentId)
            .firstOrNull
            ?.name;
        _favorite = favorite;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || ticket != _request) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_saving || _exercise == null) return;
    final id = widget.id;
    final desired = !_favorite;
    setState(() => _saving = true);
    try {
      await _repo.setFavorite(id, desired);
      if (mounted && id == widget.id) setState(() => _favorite = desired);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save favorite. Retry.')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _muscleGroup(String role, String title) {
    final names = _links
        .where((m) => m.role == role)
        .map((m) => _muscles[m.muscleId] ?? m.muscleId)
        .toList();
    if (names.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [for (final name in names) Chip(label: Text(name))],
        ),
      ],
    );
  }

  Widget _content(Exercise item) {
    final asset = item.assetPath;
    final cautions = item.cautions;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(item.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            Chip(label: Text(_equipment ?? 'No equipment')),
            Chip(label: Text(_label(item.category))),
            if (item.difficulty case final String difficulty)
              Chip(label: Text(_label(difficulty))),
            Chip(label: Text(_label(item.loadMode))),
          ],
        ),
        if (asset != null && asset.isNotEmpty) ...[
          const SizedBox(height: 16),
          Image.asset(
            asset,
            semanticLabel: item.assetAlt ?? 'Exercise equipment illustration',
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Equipment illustration unavailable'),
              ),
            ),
          ),
          const Text('Equipment illustration — not a movement demonstration.'),
        ],
        _muscleGroup('primary', 'Primary muscles'),
        _muscleGroup('secondary', 'Secondary muscles'),
        const SizedBox(height: 16),
        Text(
          item.isCustom == 1
              ? 'Custom exercise — your own notes'
              : 'Draft guidance — not independently reviewed',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 16),
        Text('Instructions', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(item.instructions),
        if (cautions != null && cautions.trim().isNotEmpty) ...[
          const SizedBox(height: 20),
          Text('Cautions', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(cautions),
        ],
        if (item.isArchived == 1)
          const Padding(
            padding: EdgeInsets.only(top: 16),
            child: Text('Archived exercise — kept for past training records.'),
          ),
        if (widget.onPick != null && item.isArchived == 0) ...[
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => widget.onPick!(widget.id),
            child: const Text('Select exercise'),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Exercise details'),
      actions: [
        if (_exercise != null && (_exercise!.isArchived == 0 || _favorite))
          IconButton(
            onPressed: _saving ? null : _toggleFavorite,
            tooltip: _favorite ? 'Remove favorite' : 'Add favorite',
            icon: Icon(_favorite ? Icons.star : Icons.star_border),
          ),
      ],
    ),
    body: SafeArea(
      child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _failed
          ? _ExerciseError(text: 'Could not load this exercise.', retry: _load)
          : _exercise == null
          ? const Center(child: Text('Exercise not found.'))
          : _content(_exercise!),
    ),
  );
}

class _ExerciseError extends StatelessWidget {
  const _ExerciseError({required this.text, required this.retry});
  final String text;
  final VoidCallback retry;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text),
        TextButton(onPressed: retry, child: const Text('Retry')),
      ],
    ),
  );
}

class _CustomExerciseSheet extends StatefulWidget {
  const _CustomExerciseSheet({
    required this.repository,
    required this.muscles,
    required this.equipment,
  });
  final ExerciseRepository repository;
  final List<MuscleGroup> muscles;
  final List<EquipmentData> equipment;

  @override
  State<_CustomExerciseSheet> createState() => _CustomExerciseSheetState();
}

class _CustomExerciseSheetState extends State<_CustomExerciseSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _instructions = TextEditingController();
  final _cautions = TextEditingController();
  String? _muscle;
  String? _equipment;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _instructions.dispose();
    _cautions.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final id = await widget.repository.createCustom(
        name: _name.text.trim(),
        equipmentId: _equipment!,
        muscleId: _muscle!,
        instructions: _instructions.text.trim(),
        cautions: _cautions.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(id);
    } on ArgumentError {
      if (mounted) {
        setState(() => _error = 'Check the exercise fields and try again.');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not save. Your entries are still here.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String? _required(String? input) =>
      input == null || input.trim().isEmpty ? 'Required' : null;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _form,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Create custom exercise',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              enabled: !_saving,
              maxLength: 80,
              decoration: const InputDecoration(labelText: 'Exercise name'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _equipment,
              isExpanded: true,
              items: [
                for (final e in widget.equipment)
                  if (e.id != null)
                    DropdownMenuItem(value: e.id!, child: Text(e.name)),
              ],
              decoration: const InputDecoration(labelText: 'Equipment'),
              validator: _required,
              onChanged: _saving ? null : (value) => _equipment = value,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _muscle,
              isExpanded: true,
              items: [
                for (final m in widget.muscles)
                  if (m.id != null)
                    DropdownMenuItem(value: m.id!, child: Text(m.name)),
              ],
              decoration: const InputDecoration(labelText: 'Primary muscle'),
              validator: _required,
              onChanged: _saving ? null : (value) => _muscle = value,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _instructions,
              enabled: !_saving,
              maxLength: 2000,
              minLines: 2,
              maxLines: 5,
              decoration: const InputDecoration(labelText: 'Instructions'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _cautions,
              enabled: !_saving,
              maxLength: 1000,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Cautions'),
              validator: _required,
            ),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'Saving…' : 'Save exercise'),
            ),
            TextButton(
              onPressed: _saving ? null : () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    ),
  );
}
