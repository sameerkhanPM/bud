import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:key_change_entertainment/config/theme/app_colors.dart';
import 'package:key_change_entertainment/core/components/smooth_corner/smooth_rectangle_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_in_view.dart';
import 'package:key_change_entertainment/modules/auth/presentation/widgets/bg_widget.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/subscription_view.dart';

class SplashView extends StatefulWidget {
  const SplashView.builder(
    BuildContext context,
    GoRouterState state, {
    super.key,
  });

  static final String path = '/splash';
  static final String name = 'splash';

  @override
  SplashViewState createState() => SplashViewState();
}

class SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  double _fontSize = 2;
  double _containerSize = 1.5;
  double _textOpacity = 0.0;
  double _containerOpacity = 0.0;

  late AnimationController _controller;
  late Animation<double> animation1;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    animation1 =
        Tween<double>(begin: 40, end: 20).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.fastLinearToSlowEaseIn,
          ),
        )..addListener(() {
          setState(() {
            _textOpacity = 1.0;
          });
        });

    _controller.forward();

    Timer(Duration(seconds: 2), () {
      setState(() {
        _fontSize = 1.06;
      });
    });

    Timer(Duration(seconds: 2), () {
      setState(() {
        _containerSize = 2;
        _containerOpacity = 1;
      });
    });

    Timer(Duration(seconds: 4), () async {
      bool isLoggedIn = await AuthService.instance.isLoggedInAsync;
      if (!mounted) return;

      if (!isLoggedIn) {
        context.goNamed(SignInView.name);
        return;
      }

      if (AppConstants.testBuild) {
        context.goNamed(HomeView.name);
        return;
      }

      final uid = FirebaseAuth.instance.currentUser?.uid;
      UserModel? user;
      if (uid != null) {
        user = await Database.instance.getUserById(uid);
      }

      if (!mounted) return;

      final bool hasActiveSubscription = _isSubscriptionActive(user);
      if (hasActiveSubscription) {
        context.goNamed(HomeView.name);
      } else {
        context.goNamed(SubscriptionView.name);
      }
    });
  }

  bool _isSubscriptionActive(UserModel? user) {
    if (user == null) return false;
    if (user.subscriptionPlan == null || user.subscriptionPlan!.isEmpty) {
      return false;
    }
    if (user.subscriptionEndDate == null) return true;
    return user.subscriptionEndDate!.isAfter(DateTime.now());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    TextTheme textTheme = Theme.of(context).textTheme;
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: BgWidget(
        child: Stack(
          children: [
            Column(
              children: [
                AnimatedContainer(
                  duration: Duration(milliseconds: 2000),
                  curve: Curves.fastLinearToSlowEaseIn,
                  height: height / _fontSize,
                ),
                AnimatedOpacity(
                  duration: Duration(milliseconds: 1000),
                  opacity: _textOpacity,
                  child: Text(
                    'KEY CHANGE',
                    style: textTheme.headlineMedium!.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: animation1.value,
                    ),
                  ),
                ),
              ],
            ),
            Center(
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 2000),
                curve: Curves.fastLinearToSlowEaseIn,
                opacity: _containerOpacity,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 2000),
                  curve: Curves.fastLinearToSlowEaseIn,
                  height: width / _containerSize,
                  width: width / _containerSize,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: AppColors.kYellow,
                    shape: SmoothRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      smoothness: 1,
                    ),
                  ),
                  child: Image.asset('assets/images/app_logo_full.png'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PageTransition extends PageRouteBuilder {
  final Widget page;

  PageTransition(this.page)
    : super(
        pageBuilder: (context, animation, anotherAnimation) => page,
        transitionDuration: Duration(milliseconds: 2000),
        transitionsBuilder: (context, animation, anotherAnimation, child) {
          animation = CurvedAnimation(
            curve: Curves.fastLinearToSlowEaseIn,
            parent: animation,
          );
          return Align(
            alignment: Alignment.bottomCenter,
            child: SizeTransition(
              sizeFactor: animation,
              axisAlignment: 0,
              child: page,
            ),
          );
        },
      );
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text(
          'YOUR APP\'S NAME',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
    );
  }
}
