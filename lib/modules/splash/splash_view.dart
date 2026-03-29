import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';
import 'package:key_change_entertainment/modules/auth/presentation/views/sign_in_view.dart';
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

class SplashViewState extends State<SplashView> {
  late VideoPlayerController _videoController;
  bool _navigated = false;
  bool _initialized = false;
  Timer? _fallbackTimer;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    _videoController = VideoPlayerController.asset('assets/splash_screen.mp4');

    // Fallback: navigate after 5 seconds if video fails or takes too long
    _fallbackTimer = Timer(const Duration(seconds: 5), _navigateNext);

    try {
      await _videoController.initialize();
      if (!mounted) return;

      setState(() => _initialized = true);
      _videoController.addListener(_onVideoProgress);
      await _videoController.play();
    } catch (e) {
      debugPrint('Video init error: $e');
      // Fallback timer will handle navigation
    }
  }

  void _onVideoProgress() {
    if (_navigated) return;
    final value = _videoController.value;
    if (value.isInitialized &&
        !value.isPlaying &&
        value.position.inMilliseconds > 0 &&
        value.position >= value.duration) {
      _navigateNext();
    }
  }

  Future<void> _navigateNext() async {
    if (_navigated) return;
    _navigated = true;
    _fallbackTimer?.cancel();

    final bool isLoggedIn = await AuthService.instance.isLoggedInAsync;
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

    if (_isSubscriptionActive(user)) {
      context.goNamed(HomeView.name);
    } else {
      context.goNamed(SubscriptionView.name);
    }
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
    _fallbackTimer?.cancel();
    _videoController.removeListener(_onVideoProgress);
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _initialized
          ? SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
