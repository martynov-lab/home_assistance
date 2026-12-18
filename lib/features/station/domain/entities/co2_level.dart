/// CO2 band by the thresholds from the station settings.
enum Co2Level {
  good('good'),
  moderate('moderate'),
  high('high');

  const Co2Level(this.wire);

  final String wire;

  /// `null` for a missing or unknown value.
  static Co2Level? parse(String? raw) {
    for (final level in values) {
      if (level.wire == raw) return level;
    }
    return null;
  }
}
