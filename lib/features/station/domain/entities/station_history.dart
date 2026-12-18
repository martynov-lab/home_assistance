import 'history_point.dart';
import 'history_range.dart';
import 'metric.dart';

/// History series ordered from old to new; the last sample is at [end].
class StationHistory {
  const StationHistory({
    required this.range,
    required this.step,
    required this.end,
    required this.count,
    required this.series,
  });

  final HistoryRange range;
  final Duration step;

  /// Time of the last sample; `null` while the station has no clock.
  final DateTime? end;

  /// Samples collected so far; earlier ones are `null`.
  final int count;
  final Map<Metric, List<double?>> series;

  /// Samples of [metric] with times; [now] stands in for a missing [end].
  List<HistoryPoint> points(Metric metric, {required DateTime now}) {
    final values = series[metric] ?? const [];
    final last = end ?? now;
    return [
      for (var i = 0; i < values.length; i++)
        HistoryPoint(last.subtract(step * (values.length - 1 - i)), values[i]),
    ];
  }

  /// Non-null samples of [metric] only.
  List<double> values(Metric metric) => [
    for (final value in series[metric] ?? const <double?>[]) ?value,
  ];
}
