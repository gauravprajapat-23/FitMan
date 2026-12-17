// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/repositories/onboarding_repository.dart';
import '../../core/repositories/profile_repository.dart';
import '../../core/repositories/settings_repository.dart';
import '../../core/units/units.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key, required this.onContinue});
  final Future<void> Function() onContinue;

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  bool _saving = false;
  bool _failed = false;

  Future<void> _continue() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await widget.onContinue();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _saving ? null : _continue,
              child: const Text('Skip'),
            ),
          ),
          const SizedBox(height: 24),
          Icon(
            Icons.fitness_center_rounded,
            size: 72,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 24),
          Text(
            'Build your training habit',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 12),
          const Text(
            'FitMan is your personal gym journal. Keep your training information in one place, even without internet.',
          ),
          const SizedBox(height: 32),
          const ListTile(
            leading: Icon(Icons.edit_note),
            title: Text('Your training, your pace'),
            subtitle: Text(
              'Set up your profile with only what you want to share.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.lock_outline),
            title: Text('Stored on your device'),
            subtitle: Text('No account or cloud database is required.'),
          ),
          const SizedBox(height: 32),
          if (_failed)
            const Text('Could not save your progress. Please retry.'),
          FilledButton(
            onPressed: _saving ? null : _continue,
            child: Text(_saving ? 'Saving…' : 'Get started'),
          ),
        ],
      ),
    ),
  );
}

class SetupScreen extends StatefulWidget {
  const SetupScreen({
    super.key,
    required this.repository,
    required this.onComplete,
    required this.onBack,
  });
  final OnboardingRepository repository;
  final VoidCallback onComplete;
  final Future<void> Function() onBack;

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _form = GlobalKey<FormState>();
  final _nickname = TextEditingController();
  final _goal = TextEditingController();
  final _weight = TextEditingController();
  final _height = TextEditingController();
  WeightUnit _weightUnit = WeightUnit.kg;
  LengthUnit _lengthUnit = LengthUnit.cm;
  TrainingExperience? _experience;
  bool _adult = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_nickname, _goal, _weight, _height]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _parse(String input) => double.tryParse(input.trim());
  String? _numberError(String? input) {
    if (input == null || input.trim().isEmpty) return null;
    final v = _parse(input);
    return v == null || !v.isFinite || v <= 0
        ? 'Enter a positive number'
        : null;
  }

  void _convert(TextEditingController c, double Function(double) convert) {
    final value = _parse(c.text);
    if (value != null && value.isFinite && value > 0) {
      final result = convert(value);
      if (result.isFinite) {
        c.text = result.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
      }
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    if (!_form.currentState!.validate()) return;
    if (!_adult) {
      setState(() => _error = 'Confirm that you are 18 or older to continue.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.repository.complete(
        adult: _adult,
        nickname: _nickname.text,
        goal: _goal.text,
        experience: _experience,
        weightUnit: _weightUnit,
        lengthUnit: _lengthUnit,
        weight: _parse(_weight.text),
        height: _parse(_height.text),
      );
      if (mounted) widget.onComplete();
    } catch (_) {
      if (mounted) {
        setState(
          () => _error =
              'Could not save your profile. Your entries are still here; retry.',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _back() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onBack();
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not save progress. Please retry.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        onPressed: _busy ? null : _back,
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back to introduction',
      ),
      title: const Text('Your profile'),
    ),
    body: SafeArea(
      child: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Make it yours',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Only adult confirmation is required. You can leave everything else blank.',
            ),
            const SizedBox(height: 24),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _adult,
              onChanged: _busy
                  ? null
                  : (v) => setState(() {
                      _adult = v ?? false;
                      _error = null;
                    }),
              title: const Text('I am 18 or older'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nickname,
              enabled: !_busy,
              maxLength: 80,
              decoration: const InputDecoration(
                labelText: 'Nickname (optional)',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TrainingExperience>(
              initialValue: _experience,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Training experience (optional)',
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Not specified'),
                ),
                ...TrainingExperience.values.map(
                  (v) => DropdownMenuItem(value: v, child: Text(v.name)),
                ),
              ],
              onChanged: _busy ? null : (v) => setState(() => _experience = v),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _goal,
              enabled: !_busy,
              maxLength: 200,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Training goal (optional)',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Preferred units',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<WeightUnit>(
              initialValue: _weightUnit,
              decoration: const InputDecoration(labelText: 'Weight unit'),
              items: WeightUnit.values
                  .map((v) => DropdownMenuItem(value: v, child: Text(v.name)))
                  .toList(),
              onChanged: _busy
                  ? null
                  : (v) {
                      if (v != null && v != _weightUnit) {
                        setState(() {
                          _convert(
                            _weight,
                            v == WeightUnit.lb ? Units.kgToLb : Units.lbToKg,
                          );
                          _weightUnit = v;
                        });
                      }
                    },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _weight,
              enabled: !_busy,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Weight (${_weightUnit.name}, optional)',
              ),
              validator: _numberError,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<LengthUnit>(
              initialValue: _lengthUnit,
              decoration: const InputDecoration(labelText: 'Length unit'),
              items: LengthUnit.values
                  .map(
                    (v) => DropdownMenuItem(
                      value: v,
                      child: Text(v == LengthUnit.inch ? 'in' : 'cm'),
                    ),
                  )
                  .toList(),
              onChanged: _busy
                  ? null
                  : (v) {
                      if (v != null && v != _lengthUnit) {
                        setState(() {
                          _convert(
                            _height,
                            v == LengthUnit.inch ? Units.cmToIn : Units.inToCm,
                          );
                          _lengthUnit = v;
                        });
                      }
                    },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _height,
              enabled: !_busy,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText:
                    'Height (${_lengthUnit == LengthUnit.inch ? 'in' : 'cm'}, optional)',
              ),
              validator: _numberError,
            ),
            const SizedBox(height: 24),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: Text(_busy ? 'Saving…' : 'Finish setup'),
            ),
          ],
        ),
      ),
    ),
  );
}
