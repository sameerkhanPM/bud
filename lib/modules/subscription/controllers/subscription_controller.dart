import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/widgets/plan_card.dart';

class SubscriptionController extends GetxController {
  PlanType _planType = PlanType.silver;
  PlanType get planType => _planType;

  void selectPlanType(PlanType type) {
    _planType = type;
    update();
  }

  Future<void> startSubscription({required VoidCallback onComplete}) async {
    await NetworkCall.networkCall(
      future: () async {
        await Future.delayed(Duration(seconds: 3));
      },
      onComplete: (_) {
        AppToaster.showToast(
          'Subscription Purchased',

          subTitle: 'Congratulations, You are good to go',
        );
        onComplete.call();
      },
    );
  }
}
