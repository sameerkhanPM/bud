import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/config/routes/app_shell_router.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_in_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_up_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/forgot_password_view.dart';
import 'package:key_change_entertainment/modules/splash/splash_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/demo_songs_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/subscription_view.dart';

typedef R = AppRouter;

class AppRouter {
  static GoRouter get router => _router;

  // GoRouter configuration
  static final _router = GoRouter(
    initialLocation: SplashView.path,
    navigatorKey: navigatorKey,
    routes: [
      AppShellRouter.shellRoute,
      GoRoute(
        path: SplashView.path,
        name: SplashView.name,
        builder: SplashView.builder,
      ),
      GoRoute(
        path: SignInView.path,
        name: SignInView.name,
        builder: SignInView.builder,
        routes: [
          GoRoute(
            path: SignUpView.path,
            name: SignUpView.name,
            builder: SignUpView.builder,
          ),
          GoRoute(
            path: ForgotPasswordView.path,
            name: ForgotPasswordView.name,
            builder: ForgotPasswordView.builder,
          ),
        ],
      ),
      GoRoute(
        path: SubscriptionView.path,
        name: SubscriptionView.name,
        builder: SubscriptionView.builder,
        routes: [
          GoRoute(
            path: DemoSongsView.path,
            name: DemoSongsView.name,
            builder: DemoSongsView.builder,
          ),
        ],
      ),
    ],
  );
}
