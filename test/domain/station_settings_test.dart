import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/features/station/domain/entities/station_settings.dart';
import 'package:home_assistance/features/station/domain/usecases/save_station_settings.dart';

import '../fakes.dart';

void main() {
  group('$StationSettings', () {
    test('validate accepts thresholds inside the range', () {
      expect(_settings(yellow: 800, red: 1200).validate, returnsNormally);
    });

    test('validate rejects a high threshold not above the moderate one', () {
      expect(
        _settings(yellow: 1200, red: 1200).validate,
        throwsA(isA<ValidationFailure>()),
      );
    });

    test('validate rejects a threshold outside 400..5000', () {
      expect(
        _settings(yellow: 300, red: 1200).validate,
        throwsA(isA<ValidationFailure>()),
      );
    });
  });

  group('$SaveStationSettings', () {
    test('does not send invalid settings to the station', () async {
      final repository = FakeStationRepository();

      await expectLater(
        SaveStationSettings(repository)(_settings(yellow: 1500, red: 1000)),
        throwsA(isA<ValidationFailure>()),
      );
      expect(repository.saved, isEmpty);
    });
  });
}

StationSettings _settings({required int yellow, required int red}) =>
    StationSettings(
      ledEnabled: true,
      co2Abc: false,
      co2Yellow: yellow,
      co2Red: red,
    );
