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

  Completer<List<PurchaseDetails>>? _restoreCompleter;
  final List<PurchaseDetails> _restoredPurchases = [];
  Timer? _restoreTimer;

  Future<void> initialize() async {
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
    await _checkAvailability();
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

  /// Asks Google Play whether the user has an active subscription.
  /// Returns true if any of the three plan IDs are found as restored purchases.
  Future<bool> hasActivePlayStoreSubscription() async {
    if (!isAvailable) return false;
    _restoredPurchases.clear();
    _restoreCompleter = Completer<List<PurchaseDetails>>();
    await _iap.restorePurchases();
    // If no purchases exist the stream never fires — complete after 5s
    _restoreTimer?.cancel();
    _restoreTimer = Timer(const Duration(seconds: 5), () {
      if (_restoreCompleter != null && !_restoreCompleter!.isCompleted) {
        _restoreCompleter!.complete(List.from(_restoredPurchases));
      }
    });
    try {
      final purchases = await _restoreCompleter!.future.timeout(
        const Duration(seconds: 10),
      );
      return purchases.any((p) => _kIds.contains(p.productID));
    } catch (_) {
      return false;
    }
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
    // All products (including subscriptions) use buyNonConsumable
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      _handlePurchaseDetails(purchaseDetails);
    }
  }

  void _handlePurchaseDetails(PurchaseDetails purchaseDetails) {
    // If a restore check is in progress, collect restored purchases
    if (_restoreCompleter != null && !_restoreCompleter!.isCompleted) {
      if (purchaseDetails.status == PurchaseStatus.restored ||
          purchaseDetails.status == PurchaseStatus.purchased) {
        _restoredPurchases.add(purchaseDetails);
        // Debounce: complete 1s after the last restored item arrives
        _restoreTimer?.cancel();
        _restoreTimer = Timer(const Duration(seconds: 1), () {
          if (!_restoreCompleter!.isCompleted) {
            _restoreCompleter!.complete(List.from(_restoredPurchases));
          }
        });
      } else if (purchaseDetails.status == PurchaseStatus.error) {
        _restoreTimer?.cancel();
        if (!_restoreCompleter!.isCompleted) {
          _restoreCompleter!.complete([]);
        }
      }
      if (purchaseDetails.pendingCompletePurchase) {
        _iap.completePurchase(purchaseDetails);
      }
      return;
    }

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
        _iap.completePurchase(purchaseDetails);
      }
    }
  }

  void dispose() {
    _restoreTimer?.cancel();
    _subscription.cancel();
  }
}
