import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/features/station/data/mappers/station_json.dart';
import 'package:home_assistance/features/station/domain/entities/history_stats.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';

import '../samples.dart';

void main() {
  group('StationHistory', () {
    test('points places the last sample at end and steps back', () {
      final history = stationHistoryFromJson(historyJson([400, 410, 420]));
      final end = DateTime.fromMillisecondsSinceEpoch(1765900000000);

      final points = history.points(Metric.co2, now: DateTime(2000));

      expect(points.last.time, equals(end));
      expect(
        points.first.time,
        equals(end.subtract(const Duration(minutes: 2))),
      );
    });

    test('points counts back from now when the station has no clock', () {
      final history = stationHistoryFromJson(
        historyJson([400, 410], end: null),
      );
      final now = DateTime(2026, 12, 17, 12);

      final points = history.points(Metric.co2, now: now);

      expect(points.last.time, equals(now));
    });

    test('values skips gaps', () {
      final history = stationHistoryFromJson(
        historyJson([null, 410, null, 430]),
      );

      expect(history.values(Metric.co2), equals([410.0, 430.0]));
    });
  });

  group('$HistoryStats', () {
    test('of returns min, max, average and the latest value', () {
      final stats = HistoryStats.of([420, 400, 440, 410])!;

      expect(stats.min, equals(400));
      expect(stats.max, equals(440));
      expect(stats.average, equals(417.5));
      expect(stats.latest, equals(410));
    });

    test('of returns null for an empty series', () {
      expect(HistoryStats.of(const []), isNull);
    });
  });
}
