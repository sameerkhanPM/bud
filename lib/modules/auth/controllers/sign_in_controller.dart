import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/routes/router.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';
import 'package:key_change_entertainment/core/services/iap_service.dart';
import 'package:key_change_entertainment/modules/auth/repository/auth_repository.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/subscription_view.dart';

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool _isRememberMe = false;
  bool get isRememberMe => _isRememberMe;

  bool _isResetLinkSent = false;
  bool get isResetLinkSent => _isResetLinkSent;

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

  @override
  void onInit() {
    super.onInit();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final String? savedEmail = await CacheManager.instance.getData(
      AppConstants.savedEmail,
    );
    final String? savedPassword = await CacheManager.instance.getData(
      AppConstants.savedPassword,
    );

    if (savedEmail != null &&
        savedEmail.isNotEmpty &&
        savedPassword != null &&
        savedPassword.isNotEmpty) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
      _isRememberMe = true;
      update();
    }
  }

  void toggleIsRemember() {
    _isRememberMe = !isRememberMe;
    update();
  }

  Future<void> socialLogin() async {
    UserCredential? userCredential;
    await NetworkCall.networkCall(
      future: () async {
        userCredential = await AuthRepository.instance.signInWithGoogle();
      },
      onError: (error, stackTrace) {
        AppToaster.showToast(
          'Error',
          subTitle: error.toString(),
          type: ToastificationType.error,
        );
        log(error.toString(), stackTrace: stackTrace);
      },
      onComplete: (_) async {
        if (userCredential == null) return;
        AppToaster.showToast(
          'Login Successful',
          subTitle: 'You are now logged in to your account',
        );
        await NetworkCall.networkCall(
          future: () => IAPService.instance.hasActivePlayStoreSubscription(),
          onComplete: (hasPlayStoreSub) {
            if (hasPlayStoreSub ?? false) {
              R.router.goNamed(HomeView.name);
            } else {
              R.router.goNamed(SubscriptionView.name);
            }
          },
          onError: (_, __) => R.router.goNamed(SubscriptionView.name),
        );
      },
    );
  }

  Future<void> signIn() async {
    UserCredential? userCredential;
    await NetworkCall.networkCall(
      formKey: formKey,
      future: () async {
        userCredential = await AuthRepository.instance.signIn(
          email: emailController.text,
          password: passwordController.text,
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
      onComplete: (_) async {
        await CacheManager.instance.saveData(
          AppConstants.userId,
          userCredential!.user!.uid,
        );
        final UserModel? user = await Database.instance.getUserById(
          userCredential!.user!.uid,
        );
        await CacheManager.instance.saveData(
          AppConstants.username,
          user?.fullName ?? userCredential!.user!.displayName ?? '',
        );
        await CacheManager.instance.saveData(
          AppConstants.email,
          user?.email ?? userCredential!.user!.email ?? '',
        );

        if (_isRememberMe) {
          await CacheManager.instance.saveData(
            AppConstants.savedEmail,
            emailController.text,
          );
          await CacheManager.instance.saveData(
            AppConstants.savedPassword,
            passwordController.text,
          );
        } else {
          await CacheManager.instance.removeData(AppConstants.savedEmail);
          await CacheManager.instance.removeData(AppConstants.savedPassword);
        }

        AppToaster.showToast(
          'Login Successful',
          subTitle: 'Credential verified now you can use the application',
        );
        await NetworkCall.networkCall(
          future: () => IAPService.instance.hasActivePlayStoreSubscription(),
          onComplete: (hasPlayStoreSub) {
            if (AppConstants.testBuild || (hasPlayStoreSub ?? false)) {
              R.router.goNamed(HomeView.name);
            } else {
              R.router.goNamed(SubscriptionView.name);
            }
          },
          onError: (_, __) => R.router.goNamed(SubscriptionView.name),
        );
      },
    );
  }

  Future<void> forgotPassword() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      AppToaster.showToast(
        'Email Required',
        subTitle: 'Please enter your email address to reset your password.',
        type: ToastificationType.warning,
      );
      return;
    }

    await NetworkCall.networkCall(
      future: () async {
        await AuthRepository.instance.sendPasswordResetEmail(email);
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
        _isResetLinkSent = true;
        update();
        AppToaster.showToast(
          'Reset Link Sent',
          subTitle: 'Password reset link has been sent to $email.',
          type: ToastificationType.success,
        );
      },
    );
  }
}
