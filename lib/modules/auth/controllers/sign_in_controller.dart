import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/routes/router.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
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
    await NetworkCall.networkCall(
      formKey: formKey,
      future: () async {
        await AuthRepository.instance.signIn(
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
      onComplete: (_) {
        AppToaster.showToast(
          'Login Successful',
          subTitle: 'Credential verified now you can use the application',
        );
        R.router.goNamed(SubscriptionView.name);
      },
    );
  }
}
