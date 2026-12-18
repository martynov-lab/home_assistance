import 'dart:io';

import 'package:home_widget/home_widget.dart';

import 'package:home_assistance/features/station/domain/entities/station_state.dart';

import '../domain/home_screen_widget_sink.dart';

/// Writes readings to the Android widget storage; keys match `MeteoWidget.kt`.
class AndroidHomeScreenWidgetSink implements HomeScreenWidgetSink {
  const AndroidHomeScreenWidgetSink();

  static const String _provider =
      'com.martynovlab.home_assistance.MeteoWidgetProvider';

  @override
  Future<void> publish(StationState state, DateTime updatedAt) async {
    if (!Platform.isAndroid) return;
    final values = <String, String?>{
      'co2': state.co2?.toString(),
      'co2_level': state.co2Level?.wire,
      'temperature': state.temperature?.toStringAsFixed(1),
      'humidity': state.humidity?.round().toString(),
      'pressure': state.pressureMmHg?.round().toString(),
      'battery': state.battery.percent.toString(),
      'updated_at': updatedAt.millisecondsSinceEpoch.toString(),
    };
    for (final MapEntry(:key, :value) in values.entries) {
      await HomeWidget.saveWidgetData<String>(key, value);
    }
    await HomeWidget.updateWidget(qualifiedAndroidName: _provider);
  }

  @override
  Future<void> setBaseUrl(String baseUrl) async {
    if (!Platform.isAndroid) return;
    await HomeWidget.saveWidgetData<String>('base_url', baseUrl);
  }
}
