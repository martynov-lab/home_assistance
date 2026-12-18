/// History window the station keeps in memory.
enum HistoryRange {
  hour('hour'),
  day('day');

  const HistoryRange(this.wire);

  /// Value of the `range` query parameter.
  final String wire;
}
