import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';

import 'package:home_assistance/widgets/widgets.dart';

import '../../widgets/connection_status.dart';
import '../../widgets/dashboard_content.dart';
import '../../widgets/loading_placeholder.dart';
import 'dashboard_wm.dart';

/// Current readings of the station.
class DashboardPage extends ElementaryWidget<DashboardWidgetModel> {
  const DashboardPage({super.key}) : super(dashboardWidgetModelFactory);

  static const routePath = '/now';

  @override
  Widget build(DashboardWidgetModel wm) {
    return ListenableBuilder(
      listenable: Listenable.merge([wm.station, wm.history, wm.now]),
      builder: (context, _) {
        final station = wm.station.value;
        final state = station.state;
        return AppPage(
          title: 'Home climate',
          onRefresh: wm.refresh,
          trailing: ConnectionStatus(
            online: station.isOnline,
            updatedLabel: wm.updatedLabel(station, wm.now.value),
          ),
          children: [
            if (state != null)
              DashboardContent(
                state: state,
                history: wm.history.value,
                co2GaugeMax: DashboardWidgetModel.gaugeMaxCo2,
                staleMessage: station.isOnline ? null : wm.errorText(station),
                onOpenMetric: wm.openMetric,
              )
            else if (station.error != null)
              AppErrorView(
                title: 'Station is not reachable',
                message:
                    '${wm.errorText(station)}. Check that the phone is on the '
                    'same Wi-Fi and the address in Settings is right.',
                onRetry: wm.retry,
              )
            else
              const LoadingPlaceholder(),
          ],
        );
      },
    );
  }
}
