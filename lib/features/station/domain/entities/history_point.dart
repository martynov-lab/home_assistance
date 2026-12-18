/// One history sample; [value] is `null` for a gap.
class HistoryPoint {
  const HistoryPoint(this.time, this.value);

  final DateTime time;
  final double? value;
}
