
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/modules/dashboard/presentation/views/dashboard_view.dart';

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
      // StatefulShellBranch(
      //   initialLocation: WorkspacePage.path,
      //   //It is not necessary to provide a navigatorKey if it isn't also
      //   //needed elsewhere. If not provided, a default key will be used.
      //   routes: <RouteBase>[
      //     GoRoute(
      //       path: WorkspacePage.path,
      //       name: WorkspacePage.name,
      //       builder: WorkspacePage.builder,
      //       routes: [
      //         GoRoute(
      //           path: WorkspacePage.pathWithWorkspaceName,
      //           name: WorkspacePage.nameWithWorkspaceName,
      //           builder: WorkspacePage.builder,
      //         ),

      //       ],
      //     ),
      //   ],
      // ),
    ],
  );
}
