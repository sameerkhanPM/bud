import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/modules/dashboard/presentation/views/dashboard_view.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';
import 'package:key_change_entertainment/modules/music/presentation/views/music_view.dart';
import 'package:key_change_entertainment/modules/photos/presentation/views/photo_view.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/settings_view.dart';

class AppShellRouter {
  static StatefulShellRoute get shellRoute => _shellRoute;

  static final StatefulShellRoute _shellRoute = StatefulShellRoute.indexedStack(
    builder:
        (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) {
          return DashboardView(navigationShell: navigationShell);
        },
    branches: <StatefulShellBranch>[
      StatefulShellBranch(
        initialLocation: HomeView.path,
        routes: <RouteBase>[
          GoRoute(
            path: HomeView.path,
            name: HomeView.name,
            builder: HomeView.builder,
            routes: [
              GoRoute(
                path: MusicPlayer.path,
                name: MusicPlayer.name,
                parentNavigatorKey: navigatorKey,
                builder: MusicPlayer.builder,
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        initialLocation: MusicView.path,
        routes: <RouteBase>[
          GoRoute(
            path: MusicView.path,
            name: MusicView.name,
            builder: MusicView.builder,
          ),
        ],
      ),
      StatefulShellBranch(
        initialLocation: PhotoView.path,
        routes: <RouteBase>[
          GoRoute(
            path: PhotoView.path,
            name: PhotoView.name,
            builder: PhotoView.builder,
          ),
        ],
      ),
      StatefulShellBranch(
        initialLocation: SettingsView.path,
        routes: <RouteBase>[
          GoRoute(
            path: SettingsView.path,
            name: SettingsView.name,
            builder: SettingsView.builder,
          ),
        ],
      ),
    ],
  );
}
