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
import 'package:key_change_entertainment/modules/auth/repository/auth_repository.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/views/subscription_view.dart';

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool _isRememberMe = false;
  bool get isRememberMe => _isRememberMe;

  void toggleIsRemember() {
    _isRememberMe = !isRememberMe;
    update();
  }

  Future<void> socialLogin() async {
    await NetworkCall.networkCall(
      future: () async {
        await AuthRepository.instance.signInWithGoogle();
        // await Future.delayed(Duration(seconds: 2));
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
          'Login Successful',
          subTitle: 'You are now logged in to your account',
        );
        R.router.goNamed(SubscriptionView.name);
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
          user!.fullName,
        );
        await CacheManager.instance.saveData(AppConstants.email, user.email);

        AppToaster.showToast(
          'Login Successful',
          subTitle: 'Credential verified now you can use the application',
        );
        R.router.goNamed(SubscriptionView.name);
      },
    );
  }
}
