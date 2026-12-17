class Units {
  static double _finiteNonnegative(double value) {
    if (!value.isFinite || value < 0) {
      throw ArgumentError.value(
        value,
        'value',
        'Expected finite nonnegative number',
      );
    }
    return value;
  }

  static double kgToLb(double kg) => _finiteNonnegative(kg) / 0.45359237;
  static double lbToKg(double lb) => _finiteNonnegative(lb) * 0.45359237;
  static double cmToIn(double cm) => _finiteNonnegative(cm) / 2.54;
  static double inToCm(double inches) => _finiteNonnegative(inches) * 2.54;
}

class LocalEventDate {
  final int utcMilliseconds;
  final String localDate;
  final int offsetMinutes;
  const LocalEventDate(
    this.utcMilliseconds,
    this.localDate,
    this.offsetMinutes,
  );

  factory LocalEventDate.capture(DateTime clock) {
    final local = clock.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return LocalEventDate(
      local.toUtc().millisecondsSinceEpoch,
      '${local.year.toString().padLeft(4, '0')}-${two(local.month)}-${two(local.day)}',
      local.timeZoneOffset.inMinutes,
    );
  }
}
