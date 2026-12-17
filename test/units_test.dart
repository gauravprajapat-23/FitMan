import 'package:fitman/core/units/units.dart';
import 'package:fitman/app/screen_registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('canonical unit round trips', () {
    expect(Units.lbToKg(Units.kgToLb(100)), closeTo(100, 1e-9));
    expect(Units.inToCm(Units.cmToIn(180)), closeTo(180, 1e-9));
    expect(() => Units.lbToKg(double.nan), throwsArgumentError);
    expect(() => Units.cmToIn(-1), throwsArgumentError);
  });
  test('locked screen map has 16 unique routes', () {
    expect(screenRoutes.length, 16);
    expect(screenRoutes.values.toSet().length, 16);
  });
  test('event date retains actual instant', () {
    final instant = DateTime.utc(2026, 12, 17, 12);
    final result = LocalEventDate.capture(instant);
    expect(result.utcMilliseconds, instant.millisecondsSinceEpoch);
    expect(result.localDate, matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
  });
}
