/// Summary of a series over the collected samples.
class HistoryStats {
  const HistoryStats({
    required this.min,
    required this.max,
    required this.average,
    required this.latest,
  });

  /// `null` for a series without samples.
  static HistoryStats? of(List<double> values) {
    if (values.isEmpty) return null;
    var min = values.first;
    var max = values.first;
    var sum = 0.0;
    for (final value in values) {
      if (value < min) min = value;
      if (value > max) max = value;
      sum += value;
    }
    return HistoryStats(
      min: min,
      max: max,
      average: sum / values.length,
      latest: values.last,
    );
  }

  final double min;
  final double max;
  final double average;
  final double latest;
}
