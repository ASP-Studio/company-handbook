import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

import 'purchase_service.dart';

/// Google Play Billing through in_app_purchase. Non-consumable product.
class PlayPurchaseService implements PurchaseService {
  PlayPurchaseService(this.productId);

  final String productId;
  final _iap = InAppPurchase.instance;
  final _controller = StreamController<PurchaseUpdate>.broadcast();
  StreamSubscription<List<PurchaseDetails>>? _sub;
  ProductDetails? _product;

  @override
  Stream<PurchaseUpdate> get updates => _controller.stream;

  @override
  Future<void> init() async {
    try {
      _sub = _iap.purchaseStream.listen(_onPurchases, onError: (_) {});
    } catch (_) {}
  }

  Future<void> _onPurchases(List<PurchaseDetails> list) async {
    for (final p in list) {
      if (p.productID != productId) continue;
      switch (p.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _controller.add(const PurchaseUpdate.owned());
        case PurchaseStatus.error:
          _controller.add(const PurchaseUpdate.failed(
              'The purchase did not go through.'));
        case PurchaseStatus.pending:
        case PurchaseStatus.canceled:
          break;
      }
      if (p.pendingCompletePurchase) {
        try {
          await _iap.completePurchase(p);
        } catch (_) {}
      }
    }
  }

  @override
  Future<ProductInfo?> loadProduct() async {
    try {
      if (!await _iap.isAvailable()) return null;
      final r = await _iap.queryProductDetails({productId});
      if (r.productDetails.isEmpty) return null;
      _product = r.productDetails.first;
      return ProductInfo(price: _product!.price);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> buy() async {
    final p = _product ?? await _loadAgain();
    if (p == null) {
      _controller.add(const PurchaseUpdate.failed(
          'The store is not available right now.'));
      return;
    }
    try {
      await _iap.buyNonConsumable(
          purchaseParam: PurchaseParam(productDetails: p));
    } catch (_) {
      _controller.add(
          const PurchaseUpdate.failed('The purchase could not be started.'));
    }
  }

  Future<ProductDetails?> _loadAgain() async {
    await loadProduct();
    return _product;
  }

  @override
  Future<void> restore() async {
    try {
      await _iap.restorePurchases();
    } catch (_) {}
  }

  @override
  void dispose() {
    _sub?.cancel();
    _controller.close();
  }
}
