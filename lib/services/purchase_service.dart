import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'store_products.dart';

/// Compras REAIS via Google Play Billing (in_app_purchase).
class PurchaseService extends ChangeNotifier {
  PurchaseService._();
  static final PurchaseService instance = PurchaseService._();

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _sub;

  void Function(String productId)? _onGrant;
  void Function(String productId)? _onSubGrant;

  void onEntitlement(void Function(String productId) cb) => _onGrant = cb;
  void onSubscriptionGranted(void Function(String productId) cb) =>
      _onSubGrant = cb;

  bool _available = false;
  bool get isAvailable => _available;

  final Map<String, ProductDetails> _products = {};
  final Map<String, Completer<PurchaseResult>> _pending = {};

  Set<String> get _allIds => {for (final p in StoreProducts.all) p.id};

  String priceOf(String productId) =>
      _products[productId]?.price ??
      StoreProducts.byId(productId)?.fallbackPrice ??
      '';

  Future<void> init() async {
    _available = await _iap.isAvailable();
    if (!_available) {
      notifyListeners();
      return;
    }
    _sub = _iap.purchaseStream.listen(_onPurchaseUpdate, onError: (_) {});
    await _loadProducts();
    try {
      await _iap.restorePurchases();
    } catch (_) {}
  }

  Future<void> _loadProducts() async {
    try {
      final resp = await _iap.queryProductDetails(_allIds);
      for (final p in resp.productDetails) {
        _products[p.id] = p;
      }
      notifyListeners();
    } catch (_) {}
  }

  Future<PurchaseResult> buy(String productId) async {
    if (!_available) return PurchaseResult.unavailable;
    final product = _products[productId];
    if (product == null) return PurchaseResult.unavailable;
    final existing = _pending[productId];
    if (existing != null) return existing.future;
    final completer = Completer<PurchaseResult>();
    _pending[productId] = completer;
    try {
      await _iap.buyNonConsumable(purchaseParam: PurchaseParam(productDetails: product));
    } catch (_) {
      _pending.remove(productId);
      return PurchaseResult.error;
    }
    return completer.future;
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchases) {
    for (final pd in purchases) {
      switch (pd.status) {
        case PurchaseStatus.pending:
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _grant(pd.productID);
          _resolve(pd.productID, PurchaseResult.success);
          break;
        case PurchaseStatus.error:
          _resolve(pd.productID, PurchaseResult.error);
          break;
        case PurchaseStatus.canceled:
          _resolve(pd.productID, PurchaseResult.cancelled);
          break;
      }
      if (pd.pendingCompletePurchase) _iap.completePurchase(pd);
    }
  }

  void _grant(String productId) {
    if (StoreProducts.subscriptionIds.contains(productId)) {
      _onSubGrant?.call(productId);
    } else {
      _onGrant?.call(productId);
    }
  }

  void _resolve(String productId, PurchaseResult result) {
    final c = _pending.remove(productId);
    if (c != null && !c.isCompleted) c.complete(result);
  }

  Future<void> restore() async {
    if (_available) {
      try {
        await _iap.restorePurchases();
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
