import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/station/data/mappers/station_json.dart';
import 'package:home_assistance/features/station/domain/services/live_station_service.dart';

import '../fakes.dart';
import '../samples.dart';

void main() {
  group('$LiveStationService', () {
    late FakeStationRepository repository;
    late FakeHomeScreenWidgetSink widget;
    late LiveStationService service;
    final now = DateTime(2026, 12, 17, 12);

    setUp(() {
      repository = FakeStationRepository(
        state: stationStateFromJson(stateJson()),
      );
      widget = FakeHomeScreenWidgetSink();
      service = LiveStationService(
        repository,
        widget,
        interval: const Duration(seconds: 10),
        now: () => now,
      );
      addTearDown(service.dispose);
    });

    test('refresh stores the readings and pushes them to the widget', () async {
      await service.refresh();

      expect(service.current.isOnline, isTrue);
      expect(service.current.updatedAt, equals(now));
      expect(widget.published, hasLength(1));
    });

    test('refresh keeps the last readings when the station drops', () async {
      await service.refresh();
      repository.failure = const NetworkFailure('No connection');

      await service.refresh();

      expect(service.current.isOnline, isFalse);
      expect(service.current.state?.co2, equals(812));
      expect(service.current.error, isA<NetworkFailure>());
    });
  });
}
