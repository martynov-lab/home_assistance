import 'package:flutter_test/flutter_test.dart';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/core/network/api_client.dart';
import 'package:home_assistance/features/station/data/datasources/station_remote_datasource.dart';
import 'package:home_assistance/features/station/data/mappers/station_json.dart';
import 'package:home_assistance/features/station/data/repositories/station_repository_impl.dart';
import 'package:home_assistance/features/station/domain/entities/co2_level.dart';
import 'package:home_assistance/features/station/domain/entities/metric.dart';
import 'package:home_assistance/features/station/domain/entities/sensor_status.dart';

import '../samples.dart';

void main() {
  group('stationStateFromJson', () {
    test('parses every field of a full response', () {
      final state = stationStateFromJson(stateJson());

      expect(state.co2, equals(812));
      expect(state.co2Level, equals(Co2Level.moderate));
      expect(state.temperature, equals(23.4));
      expect(state.pressureMmHg, equals(745.2));
      expect(state.battery.percent, equals(75));
      expect(state.battery.charging, isTrue);
      expect(state.ledEnabled, isTrue);
      expect(state.sensors.climate, equals(ClimateSensor.bme280));
      expect(state.uptime, equals(const Duration(hours: 1)));
      expect(
        state.measuredAt,
        equals(DateTime.fromMillisecondsSinceEpoch(1765899995000)),
      );
    });

    test('keeps nulls for missing readings and an unknown clock', () {
      final json = stateJson()
        ..['measured_at'] = null
        ..['co2'] = null
        ..['co2_level'] = null
        ..['humidity'] = null
        ..['sensors'] = {'climate': null, 'co2': false, 'rtc': false};

      final state = stationStateFromJson(json);

      expect(state.measuredAt, isNull);
      expect(state.co2, isNull);
      expect(state.co2Level, isNull);
      expect(state.humidity, isNull);
      expect(state.sensors.climate, isNull);
    });

    test('reads an integer temperature as a double', () {
      final state = stationStateFromJson(stateJson()..['temperature'] = 23);

      expect(state.temperature, equals(23.0));
    });
  });

  group('stationHistoryFromJson', () {
    test('keeps gaps as nulls in every series', () {
      final history = stationHistoryFromJson(historyJson([null, 410, 420]));

      expect(history.series[Metric.co2], equals([null, 410.0, 420.0]));
      expect(history.step, equals(const Duration(minutes: 1)));
      expect(history.count, equals(2));
    });
  });

  group('$StationRepositoryImpl', () {
    test('fetchState reports a malformed body as an ApiFailure', () async {
      final repository = StationRepositoryImpl(
        _FakeDatasource({'co2': 'not a number'}),
      );

      expect(repository.fetchState, throwsA(isA<ApiFailure>()));
    });
  });
}

class _FakeDatasource extends StationRemoteDatasource {
  _FakeDatasource(this._state) : super(ApiClient(baseUrl: () => ''));

  final Map<String, dynamic> _state;

  @override
  Future<Map<String, dynamic>> getState() async => _state;
}
