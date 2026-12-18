import 'package:go_router/go_router.dart';

import 'package:home_assistance/features/station/domain/entities/metric.dart';

import '../../features/station/presentation/screens/charts/charts_page.dart';
import '../../features/station/presentation/screens/dashboard/dashboard_page.dart';
import '../../features/station/presentation/screens/main_shell/main_shell.dart';
import '../../features/station/presentation/screens/settings/settings_page.dart';

/// The app router: three tabs inside the shell.
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: DashboardPage.routePath,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: DashboardPage.routePath,
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: ChartsPage.routePath,
                builder: (context, state) => ChartsPage(
                  initialMetric: Metric.values
                      .asNameMap()[state.uri.queryParameters['metric']],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: SettingsPage.routePath,
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
