import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/city/presentation/city_page.dart';
import '../../features/route_weather/presentation/route_weather_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import '../../features/weather/presentation/weather_home_page.dart';
import '../../shared/widgets/layout/app_shell_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/weather',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShellPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/weather',
                name: 'weather',
                builder: (context, state) => const WeatherHomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/route-weather',
                name: 'routeWeather',
                builder: (context, state) => const RouteWeatherPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/city',
                name: 'city',
                builder: (context, state) => const CityPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                name: 'settings',
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
