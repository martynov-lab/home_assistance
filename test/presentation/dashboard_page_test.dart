import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:home_assistance/core/error/failures.dart';
import 'package:home_assistance/di/core_providers.dart';
import 'package:home_assistance/di/home_widget_providers.dart';
import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/station/data/mappers/station_json.dart';
import 'package:home_assistance/features/station/presentation/screens/dashboard/dashboard_page.dart';
import 'package:home_assistance/theme/theme.dart';

import '../fakes.dart';
import '../samples.dart';

void main() {
  group('$DashboardPage', () {
    testWidgets('shows the CO2 reading and its band after a poll', (
      tester,
    ) async {
      final repository = FakeStationRepository(
        state: stationStateFromJson(stateJson()),
        history: stationHistoryFromJson(historyJson([400, 410, 420])),
      );
      final container = await _container(repository);

      await _pumpDashboard(tester, container);
      await container.read(liveStationServiceProvider).refresh();
      await tester.pumpAndSettle();

      expect(find.text('812'), findsOneWidget);
      expect(find.text('Getting stuffy'), findsOneWidget);
      expect(find.text('23.4 °C', findRichText: true), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('shows no battery percent without a voltage', (tester) async {
      final repository = FakeStationRepository(
        state: stationStateFromJson(
          stateJson()
            ..['battery'] = {'voltage': null, 'percent': 0, 'charging': true},
        ),
      );
      final container = await _container(repository);

      await _pumpDashboard(tester, container);
      await container.read(liveStationServiceProvider).refresh();
      await tester.pumpAndSettle();

      expect(find.text('— %', findRichText: true), findsOneWidget);
      expect(find.text('Charging · No reading'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('shows the error card when the station never answered', (
      tester,
    ) async {
      final repository = FakeStationRepository()
        ..failure = const NetworkFailure('No connection to the station');
      final container = await _container(repository);

      await _pumpDashboard(tester, container);
      await container.read(liveStationServiceProvider).refresh();
      await tester.pumpAndSettle();

      expect(find.text('Station is not reachable'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });
  });
}

Future<ProviderContainer> _container(FakeStationRepository repository) async {
  SharedPreferences.setMockInitialValues({});
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(
        await SharedPreferences.getInstance(),
      ),
      stationRepositoryProvider.overrideWithValue(repository),
      homeScreenWidgetSinkProvider.overrideWithValue(
        FakeHomeScreenWidgetSink(),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<void> _pumpDashboard(WidgetTester tester, ProviderContainer container) =>
    tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const DashboardPage(),
        ),
      ),
    );
