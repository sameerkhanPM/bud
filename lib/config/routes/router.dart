import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/auth_view.dart';

typedef R = AppRouter;

class AppRouter {
  static GoRouter get router => _router;

  // GoRouter configuration
  static final _router = GoRouter(
    initialLocation: AuthView.path,
    navigatorKey: navigatorKey,
    routes: [
      // AppShellRouter.shellRoute,
      GoRoute(
        path: AuthView.path,
        name: AuthView.name,
        builder: AuthView.builder,
      ),
    ],
  );
}
