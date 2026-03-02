import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/modules/dashboard/presentation/views/dashboard_view.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/music/presentation/views/music_view.dart';
import 'package:key_change_entertainment/modules/music/presentation/views/playlist_detail_view.dart';
import 'package:key_change_entertainment/modules/music_player/models/music_player/music_player_model.dart';
import 'package:key_change_entertainment/modules/music_player/presentation/views/music_player.dart';
import 'package:key_change_entertainment/modules/photos/presentation/views/photo_view.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/account_information.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/appearance_and_personalization.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/change_password.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/faq.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/playback_and_audio.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/privacy_policy.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/settings_view.dart';
import 'package:key_change_entertainment/modules/settings/presentation/views/support_center.dart';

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
                builder: (context, state) {
                  final MusicPlayerModel? musicPlayer =
                      state.extra as MusicPlayerModel?;
                  if (musicPlayer == null) {
                    return Scaffold(
                      body: Center(
                        child: Text('Music Player required in extra'),
                      ),
                    );
                  }
                  return MusicPlayer.builder(
                    context,
                    state,
                    musicPlayer: musicPlayer,
                  );
                },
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
            routes: [
              GoRoute(
                path: PlaylistDetailView.path,
                name: PlaylistDetailView.name,
                parentNavigatorKey: navigatorKey,
                builder: (context, state) {
                  final int pIndex = int.parse(state.pathParameters['index'] ?? '0');
                  return PlaylistDetailView(playlistIndex: pIndex);
                },
              ),
            ],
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
            routes: [
              GoRoute(
                path: AccountInformation.path,
                name: AccountInformation.name,
                builder: AccountInformation.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: ChangePassword.path,
                name: ChangePassword.name,
                builder: ChangePassword.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: AppearanceAndPersonalization.path,
                name: AppearanceAndPersonalization.name,
                builder: AppearanceAndPersonalization.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: SupportCenter.path,
                name: SupportCenter.name,
                builder: SupportCenter.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: PlaybackAndAudio.path,
                name: PlaybackAndAudio.name,
                builder: PlaybackAndAudio.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: PrivacyPolicy.path,
                name: PrivacyPolicy.name,
                builder: PrivacyPolicy.builder,
                parentNavigatorKey: navigatorKey,
              ),
              GoRoute(
                path: FAQ.path,
                name: FAQ.name,
                builder: FAQ.builder,
                parentNavigatorKey: navigatorKey,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
