import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:key_change_entertainment/config/routes/router.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/utils/network_call.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';
import 'package:key_change_entertainment/modules/home/presentation/views/home_view.dart';
import 'package:key_change_entertainment/modules/subscription/presentation/widgets/plan_card.dart';
import 'package:key_change_entertainment/core/services/iap_service.dart';

class SubscriptionController extends GetxController {
  PlanType _planType = PlanType.silver;
  PlanType get planType => _planType;

  bool _isLoadingProducts = false;
  bool get isLoadingProducts => _isLoadingProducts;

  VoidCallback? successCallback;

  @override
  void onInit() {
    super.onInit();
    _initIAP();
  }

  Future<void> _initIAP() async {
    IAPService.instance.onPurchaseSuccess = (details) {
      final planFromPurchase = _planTypeFromProductId(details.productID);
      // Write to Firestore in background — don't block navigation
      _startSubscriptionOnDB(planType: planFromPurchase, onComplete: () {});
      // Navigate immediately
      successCallback?.call();
      update();
    };

    // Load products
    await IAPService.instance.loadProducts();
    _isLoadingProducts = false;
    update();
  }

  Future<void> restorePurchases() async {
    await InAppPurchase.instance.restorePurchases();
  }

  void selectPlanType(PlanType type) {
    _planType = type;
    update();
  }

  String getPlanPrice(PlanType type) {
    String id;
    switch (type) {
      case PlanType.silver:
        id = IAPService.silverPlanId;
        break;
      case PlanType.gold:
        id = IAPService.goldPlanId;
        break;
      case PlanType.platinum:
        id = IAPService.platinumPlanId;
        break;
    }

    final product = IAPService.instance.products.firstWhereOrNull(
      (element) => element.id == id,
    );
    return product?.price ?? _getFallbackPrice(type);
  }

  String _getFallbackPrice(PlanType type) {
    switch (type) {
      case PlanType.silver:
        return r'$0.99';
      case PlanType.gold:
        return r'$1.99';
      case PlanType.platinum:
        return r'$19.99';
    }
  }

  PlanType _planTypeFromProductId(String productId) {
    switch (productId) {
      case IAPService.goldPlanId:
        return PlanType.gold;
      case IAPService.platinumPlanId:
        return PlanType.platinum;
      default:
        return PlanType.silver;
    }
  }

  Future<void> startSubscription() async {
    String productId;
    switch (_planType) {
      case PlanType.silver:
        productId = IAPService.silverPlanId;
        break;
      case PlanType.gold:
        productId = IAPService.goldPlanId;
        break;
      case PlanType.platinum:
        productId = IAPService.platinumPlanId;
        break;
    }
    if (AppConstants.testBuild) {
      await _startSubscriptionOnDB(
        planType: _planType,
        onComplete: () {
          R.router.goNamed(HomeView.name);
        },
      );
      return;
    }
    await IAPService.instance.buyProduct(productId);
  }

  Future<void> _startSubscriptionOnDB({
    required PlanType planType,
    required VoidCallback onComplete,
  }) async {
    await NetworkCall.networkCall(
      future: () async {
        final userId = FirebaseAuth.instance.currentUser?.uid;
        if (userId == null) throw 'User not logged in';

        final startDate = DateTime.now();
        DateTime endDate;
        switch (planType) {
          case PlanType.silver:
            endDate = startDate.add(const Duration(days: 30));
            break;
          case PlanType.gold:
            endDate = startDate.add(const Duration(days: 90));
            break;
          case PlanType.platinum:
            endDate = startDate.add(const Duration(days: 365));
            break;
        }

        await FirebaseFirestore.instance.collection('users').doc(userId).set({
          'subscriptionPlan': planType.name,
          'subscriptionStartDate': startDate.toIso8601String(),
          'subscriptionEndDate': endDate.toIso8601String(),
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
