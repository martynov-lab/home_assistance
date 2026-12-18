/// Battery charge of the station.
class Battery {
  const Battery({
    required this.voltage,
    required this.percent,
    required this.charging,
  });

  final double? voltage;
  final int percent;

  /// External power is connected.
  final bool charging;
}
