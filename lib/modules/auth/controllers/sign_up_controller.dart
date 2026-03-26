import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/app.dart';
import 'package:key_change_entertainment/config/routes/router.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/auth/presentation/modals/theme_mode_modal.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';
import 'package:key_change_entertainment/modules/auth/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/subscription_view.dart';

class SignUpController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool _isRememberMe = false;
  bool get isRememberMe => _isRememberMe;

  void toggleIsRemember() {
    _isRememberMe = !isRememberMe;
    update();
  }

  bool _isSubscriptionActive(UserModel? user) {
    if (user == null) return false;
    if (user.subscriptionPlan == null || user.subscriptionPlan!.isEmpty) {
      return false;
    }
    if (user.subscriptionEndDate == null) {
      return true; // Legacy subscriptions without end date
    }
    return user.subscriptionEndDate!.isAfter(DateTime.now());
  }

  Future<void> socialLogin() async {
    UserCredential? userCredential;
    await NetworkCall.networkCall(
      future: () async {
        userCredential = await AuthRepository.instance.signInWithGoogle();
      },
      onComplete: (_) async {
        if (userCredential == null) return;
        AppToaster.showToast(
          'Login Successful',
          subTitle: 'You are now logged in to your account',
        );
        if (userCredential?.user != null) {
          final user = await Database.instance.getUserById(
            userCredential!.user!.uid,
          );
          if (_isSubscriptionActive(user)) {
            R.router.goNamed(HomeView.name);
            return;
          }
        }
        R.router.goNamed(SubscriptionView.name);
      },
      onError: (error, stackTrace) {
        AppToaster.showToast(
          'Error',
          subTitle: error.toString(),
          type: ToastificationType.error,
        );
        log(error.toString(), stackTrace: stackTrace);
      },
    );
  }

  Future<void> signUp() async {
    await NetworkCall.networkCall(
      formKey: formKey,
      future: () async {
        await AuthRepository.instance.signUp(
          email: emailController.text,
          password: passwordController.text,
          fullName: fullNameController.text,
        );
      },
      onError: (error, stackTrace) {
        AppToaster.showToast(
          'Error',
          subTitle: error.toString(),
          type: ToastificationType.error,
        );
        log(error.toString(), stackTrace: stackTrace);
      },
      onComplete: (_) {
        AppToaster.showToast(
          'Account Created',
          subTitle:
              'We created the account for you now you can use the application',
        );
        R.router.goNamed(SubscriptionView.name);
      },
    );
  }

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      String? hasShown = await CacheManager.instance.getData(
        AppConstants.hasShownThemeDialog,
      );
      if (hasShown != 'true') {
        showDialog(
          context: navigatorKey.currentContext!,
          builder: (context) {
            return ThemeModeModal();
          },
        );
        await CacheManager.instance.saveData(
          AppConstants.hasShownThemeDialog,
          'true',
        );
      }
    });
    super.onInit();
  }
}
