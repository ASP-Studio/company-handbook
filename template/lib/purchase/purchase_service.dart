/// Result pushed by the store: ownership of the ad-free product, or an error.
class PurchaseUpdate {
  const PurchaseUpdate.owned()
      : owned = true,
        error = null;
  const PurchaseUpdate.failed(this.error) : owned = false;
  final bool owned;
  final String? error;
}

/// Price text from the store, e.g. "$2.99".
class ProductInfo {
  const ProductInfo({required this.price});
  final String price;
}

/// Billing behind an interface so tests can use a fake.
abstract class PurchaseService {
  Stream<PurchaseUpdate> get updates;

  /// Connects to the store. Never throws.
  Future<void> init();

  /// Product with the price as the store shows it; null if not available.
  Future<ProductInfo?> loadProduct();

  Future<void> buy();

  /// Asks the store for earlier purchases; they arrive through [updates].
  Future<void> restore();

  void dispose();
}
