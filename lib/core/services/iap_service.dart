import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:key_change_entertainment/core/utils/toastification.dart';

class IAPService {
  IAPService._();
  static final IAPService instance = IAPService._();

  final InAppPurchase _iap = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  // Product IDs
  static const String silverPlanId = 'silver_plan';
  static const String goldPlanId = 'gold_plan';
  static const String platinumPlanId = 'platinum_plan';

  static const Set<String> _kIds = {silverPlanId, goldPlanId, platinumPlanId};

  List<ProductDetails> products = [];
  bool isAvailable = false;

  Function(PurchaseDetails)? onPurchaseSuccess;

  void initialize() {
    final Stream<List<PurchaseDetails>> purchaseUpdated = _iap.purchaseStream;
    _subscription = purchaseUpdated.listen(
      (purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        _subscription.cancel();
      },
      onError: (error) {
        // handle error here.
      },
    );
    _checkAvailability();
  }

  Future<void> _checkAvailability() async {
    isAvailable = await _iap.isAvailable();
    if (isAvailable) {
      await loadProducts();
    }
  }

  Future<void> loadProducts() async {
    final ProductDetailsResponse response = await _iap.queryProductDetails(
      _kIds,
    );
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint('IDs not found: ${response.notFoundIDs}');
    }
    products = response.productDetails;
  }

  Future<void> buyProduct(String productId) async {
    ProductDetails? product;
    try {
      product = products.firstWhere((element) => element.id == productId);
    } catch (e) {
      AppToaster.showToast(
        'Error',
        subTitle: 'Product not found: $productId',
        type: ToastificationType.error,
      );
      return;
    }

    final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
    if (productId == silverPlanId) {
      // Silver is one-time (Consumable/Non-consumable)
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } else {
      // Gold and Platinum are subscriptions
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    }
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    purchaseDetailsList.forEach((PurchaseDetails purchaseDetails) async {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        // Show pending UI
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          AppToaster.showToast(
            'Purchase Error',
            subTitle: purchaseDetails.error?.message ?? 'Unknown error',
            type: ToastificationType.error,
          );
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          // Verify purchase here
          onPurchaseSuccess?.call(purchaseDetails);
        }
        if (purchaseDetails.pendingCompletePurchase) {
          await _iap.completePurchase(purchaseDetails);
        }
      }
    });
  }

  void dispose() {
    _subscription.cancel();
  }
}
