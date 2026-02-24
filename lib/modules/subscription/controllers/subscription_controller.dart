import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
        final userId = FirebaseAuth.instance.currentUser?.uid;
        if (userId == null) throw 'User not logged in';

        await FirebaseFirestore.instance.collection('users').doc(userId).set({
          'subscriptionPlan': _planType.name,
          'subscriptionStartDate': DateTime.now().toIso8601String(),
        }, SetOptions(merge: true));
      },
      onError: (error, stackTrace) {
        AppToaster.showToast(
          'Error',
          subTitle: error.toString(),
          type: ToastificationType.error,
        );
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
