import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Outcome of a voluntary contribution, as reported by the store.
enum ContributionEvent { pending, thanks, canceled, failed }

/// When to ask for a voluntary contribution.
///
/// The app is free and ad-free: the prompt is a polite request shown after
/// every [scansPerPrompt] completed analyses and never gates any feature.
class ContributionPromptPolicy {
  const ContributionPromptPolicy._();

  static const scansPerPrompt = 3;

  static bool shouldPromptAfter(int completedScans) {
    return completedScans > 0 && completedScans % scansPerPrompt == 0;
  }
}

/// Persists how many analyses have been completed, across app restarts.
class ScanCounterStore {
  const ScanCounterStore();

  static const _key = 'graphometry_completed_scans_v1';

  Future<int> increment() async {
    final prefs = await SharedPreferences.getInstance();
    final next = (prefs.getInt(_key) ?? 0) + 1;
    await prefs.setInt(_key, next);
    return next;
  }
}

/// Google Play Billing wrapper for the voluntary contribution (consumable,
/// so it can be given more than once).
class ContributionStore {
  ContributionStore({InAppPurchase? inAppPurchase})
    : _inAppPurchase = inAppPurchase ?? InAppPurchase.instance;

  static const productId = 'support_contribution_129';
  static const fallbackPriceLabel = '€1.29';

  final InAppPurchase _inAppPurchase;
  final _events = StreamController<ContributionEvent>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;
  ProductDetails? _product;
  bool _disposed = false;

  Stream<ContributionEvent> get events => _events.stream;

  /// True when the product was found in the store and can be bought.
  bool get isReady => _product != null;

  /// Localized store price, or [fallbackPriceLabel] before it loads.
  String get priceLabel => _product?.price ?? fallbackPriceLabel;

  Future<void> init() async {
    _purchaseSubscription = _inAppPurchase.purchaseStream.listen(
      _onPurchaseUpdates,
      onError: (_) => _emit(ContributionEvent.failed),
    );
    try {
      if (!await _inAppPurchase.isAvailable()) {
        return;
      }
      final response = await _inAppPurchase.queryProductDetails({productId});
      for (final item in response.productDetails) {
        if (item.id == productId) {
          _product = item;
          break;
        }
      }
    } catch (_) {
      _product = null;
    }
  }

  /// Opens the Google Play checkout. Returns false if it could not start;
  /// the final result arrives on [events].
  Future<bool> contribute() async {
    final product = _product;
    if (product == null) {
      return false;
    }
    try {
      return await _inAppPurchase.buyConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
    } catch (_) {
      return false;
    }
  }

  Future<void> _onPurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.productID != productId) {
        continue;
      }
      switch (purchase.status) {
        case PurchaseStatus.pending:
          _emit(ContributionEvent.pending);
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _emit(ContributionEvent.thanks);
          break;
        case PurchaseStatus.error:
          _emit(ContributionEvent.failed);
          break;
        case PurchaseStatus.canceled:
          _emit(ContributionEvent.canceled);
          break;
      }
      if (purchase.pendingCompletePurchase) {
        try {
          await _inAppPurchase.completePurchase(purchase);
        } catch (_) {}
      }
    }
  }

  void _emit(ContributionEvent event) {
    if (!_disposed) {
      _events.add(event);
    }
  }

  void dispose() {
    _disposed = true;
    _purchaseSubscription?.cancel();
    _events.close();
  }
}
