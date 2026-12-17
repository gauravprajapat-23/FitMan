import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

import 'app_database.dart';
import 'exercise_seed.dart';

/// Verifies the packaged artwork before applying the catalog transaction.
/// The asset paths are restricted to this bundle; no remote fallback.
class ExerciseBundle {
  static Future<void> apply(AppDatabase db, AssetBundle bundle) async {
    final source = await bundle.loadString(
      'assets/catalog/exercise_manifest.json',
    );
    final manifest = jsonDecode(source) as Map<String, dynamic>;
    final paths = <String>{};
    for (final asset
        in (manifest['illustrations'] as List).cast<Map<String, dynamic>>()) {
      final path = asset['path'] as String;
      if (!RegExp(
            r'^assets/catalog/illustrations/[a-z_]+\.png$',
          ).hasMatch(path) ||
          !paths.add(path)) {
        throw const FormatException('Invalid or duplicate illustration path');
      }
      final data = await bundle.load(path);
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      if (bytes.length != asset['bytes'] ||
          sha256.convert(bytes).toString() != asset['sha256']) {
        throw const FormatException('Exercise illustration checksum mismatch');
      }
    }
    for (final row
        in (manifest['exercises'] as List).cast<Map<String, dynamic>>()) {
      if (!paths.contains(row['asset_path'])) {
        throw const FormatException(
          'Exercise illustration missing from manifest',
        );
      }
    }
    await ExerciseSeed.apply(db, source);
  }
}
