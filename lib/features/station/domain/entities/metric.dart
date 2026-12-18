/// A measured quantity that has a history series.
enum Metric {
  co2('co2'),
  temperature('temperature'),
  humidity('humidity'),
  pressure('pressure_mmhg');

  const Metric(this.wire);

  /// Series key in the history response.
  final String wire;
}
