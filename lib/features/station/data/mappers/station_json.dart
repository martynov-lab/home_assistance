import '../../domain/entities/battery.dart';
import '../../domain/entities/co2_level.dart';
import '../../domain/entities/device_info.dart';
import '../../domain/entities/history_range.dart';
import '../../domain/entities/metric.dart';
import '../../domain/entities/sensor_status.dart';
import '../../domain/entities/station_history.dart';
import '../../domain/entities/station_settings.dart';
import '../../domain/entities/station_state.dart';

/// Parses the `/state` body.
StationState stationStateFromJson(Map<String, dynamic> json) {
  final battery = json['battery'] as Map<String, dynamic>;
  final led = json['led'] as Map<String, dynamic>;
  return StationState(
    measuredAt: _time(json['measured_at']),
    uptime: Duration(seconds: json['uptime'] as int),
    co2: json['co2'] as int?,
    co2Level: Co2Level.parse(json['co2_level'] as String?),
    co2Warming: json['co2_warming'] as bool,
    temperature: _double(json['temperature']),
    humidity: _double(json['humidity']),
    pressureHpa: _double(json['pressure_hpa']),
    pressureMmHg: _double(json['pressure_mmhg']),
    light: json['light'] as int,
    battery: Battery(
      voltage: _double(battery['voltage']),
      percent: battery['percent'] as int,
      charging: battery['charging'] as bool,
    ),
    ledEnabled: led['enabled'] as bool,
    sensors: _sensors(json['sensors'] as Map<String, dynamic>),
  );
}

/// Parses the `/history` body.
StationHistory stationHistoryFromJson(Map<String, dynamic> json) {
  final series = json['series'] as Map<String, dynamic>;
  return StationHistory(
    range: HistoryRange.values.byName(json['range'] as String),
    step: Duration(seconds: json['step'] as int),
    end: _time(json['end']),
    count: json['count'] as int,
    series: {
      for (final metric in Metric.values)
        metric: [
          for (final value in series[metric.wire] as List<dynamic>? ?? const [])
            _double(value),
        ],
    },
  );
}

/// Parses the `/info` body.
DeviceInfo deviceInfoFromJson(Map<String, dynamic> json) => DeviceInfo(
  id: json['id'] as String,
  name: json['name'] as String,
  firmware: json['fw'] as String,
  ip: json['ip'] as String,
  mac: json['mac'] as String,
  rssi: json['rssi'] as int,
  uptime: Duration(seconds: json['uptime'] as int),
  timeValid: json['time_valid'] as bool,
  sensors: _sensors(json['sensors'] as Map<String, dynamic>),
);

/// Parses the `/settings` body.
StationSettings stationSettingsFromJson(Map<String, dynamic> json) =>
    StationSettings(
      ledEnabled: json['led_enabled'] as bool,
      co2Abc: json['co2_abc'] as bool,
      co2Yellow: json['co2_yellow'] as int,
      co2Red: json['co2_red'] as int,
    );

/// Body of `POST /settings`.
Map<String, dynamic> stationSettingsToJson(StationSettings settings) => {
  'led_enabled': settings.ledEnabled,
  'co2_abc': settings.co2Abc,
  'co2_yellow': settings.co2Yellow,
  'co2_red': settings.co2Red,
};

SensorStatus _sensors(Map<String, dynamic> json) => SensorStatus(
  climate: switch (json['climate']) {
    final String name => ClimateSensor.values.byName(name),
    _ => null,
  },
  co2Ok: json['co2'] as bool,
  rtcOk: json['rtc'] as bool,
);

double? _double(Object? value) => (value as num?)?.toDouble();

/// Unix seconds (UTC) to local time.
DateTime? _time(Object? seconds) => switch (seconds) {
  final int value => DateTime.fromMillisecondsSinceEpoch(
    value * Duration.millisecondsPerSecond,
    isUtc: true,
  ).toLocal(),
  _ => null,
};
