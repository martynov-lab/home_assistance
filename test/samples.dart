/// `/state` body from the API description.
Map<String, dynamic> stateJson() => {
  'ts': 1765900000,
  'measured_at': 1765899995,
  'uptime': 3600,
  'co2': 812,
  'co2_level': 'moderate',
  'co2_warming': false,
  'temperature': 23.4,
  'humidity': 45.2,
  'pressure_hpa': 993.5,
  'pressure_mmhg': 745.2,
  'light': 1200,
  'battery': {'voltage': 3.95, 'percent': 75, 'charging': true},
  'led': {'enabled': true},
  'sensors': {'climate': 'bme280', 'co2': true, 'rtc': true},
};

/// `/history` body with [values] in every series.
Map<String, dynamic> historyJson(List<num?> values, {int? end = 1765900000}) =>
    {
      'range': 'hour',
      'step': 60,
      'end': end,
      'count': values.whereType<num>().length,
      'series': {
        'co2': values,
        'temperature': values,
        'humidity': values,
        'pressure_mmhg': values,
      },
    };
