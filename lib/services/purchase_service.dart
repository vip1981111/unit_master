import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

/// App-specific purchase result enum
enum AppPurchaseResult { pending, purchased, error, restored, canceled }

/// Service for managing in-app purchases
class PurchaseService {
  // Singleton instance
  static final PurchaseService _instance = PurchaseService._internal();
  factory PurchaseService() => _instance;
  PurchaseService._internal();

  // In-app purchase instance
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;

  // Stream subscription
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  // State
  bool _isInitialized = false;
  bool _isAvailable = false;
  bool _isPro = false;
  List<ProductDetails> _products = [];

  // Callbacks
  void Function(AppPurchaseResult status, String? message)? onPurchaseUpdate;
  void Function(bool isPro)? onProStatusChanged;

  // Getters
  bool get isInitialized => _isInitialized;
  bool get isAvailable => _isAvailable;
  bool get isPro => _isPro;
  List<ProductDetails> get products => _products;

  /// Get remove ads product details
  ProductDetails? get removeAdsProduct {
    try {
      return _products.firstWhere(
        (p) => p.id == AppConstants.removeAdsProductId,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get price string
  String get proPrice {
    return removeAdsProduct?.price ?? '\$${AppConstants.proPrice}';
  }

  /// Initialize the purchase service
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Load saved pro status
      await _loadProStatus();

      // Check if store is available
      _isAvailable = await _inAppPurchase.isAvailable();

      if (!_isAvailable) {
        debugPrint('PurchaseService: Store not available');
        _isInitialized = true;
        return;
      }

      // Set up purchase stream listener
      _subscription = _inAppPurchase.purchaseStream.listen(
        _handlePurchaseUpdate,
        onDone: () => _subscription?.cancel(),
        onError: (error) {
          debugPrint('PurchaseService: Purchase stream error: $error');
        },
      );

      // Load products
      await _loadProducts();

      _isInitialized = true;
      debugPrint('PurchaseService: Initialized successfully');
    } catch (e) {
      debugPrint('PurchaseService: Initialization error: $e');
      _isInitialized = true;
    }
  }

  /// Load products from the store
  Future<void> _loadProducts() async {
    try {
      final response = await _inAppPurchase.queryProductDetails(
        AppConstants.productIds,
      );

      if (response.error != null) {
        debugPrint(
          'PurchaseService: Error loading products: ${response.error}',
        );
        return;
      }

      if (response.notFoundIDs.isNotEmpty) {
        debugPrint(
          'PurchaseService: Products not found: ${response.notFoundIDs}',
        );
      }

      _products = response.productDetails;
      debugPrint('PurchaseService: Loaded ${_products.length} products');
    } catch (e) {
      debugPrint('PurchaseService: Error loading products: $e');
    }
  }

  /// Handle purchase updates
  void _handlePurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (final purchaseDetails in purchaseDetailsList) {
      debugPrint(
        'PurchaseService: Purchase update: ${purchaseDetails.productID} - ${purchaseDetails.status}',
      );

      switch (purchaseDetails.status) {
        case PurchaseStatus.pending:
          onPurchaseUpdate?.call(AppPurchaseResult.pending, null);
          break;

        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          _handleSuccessfulPurchase(purchaseDetails);
          break;

        case PurchaseStatus.error:
          onPurchaseUpdate?.call(
            AppPurchaseResult.error,
            purchaseDetails.error?.message ?? 'Purchase failed',
          );
          break;

        case PurchaseStatus.canceled:
          onPurchaseUpdate?.call(AppPurchaseResult.canceled, null);
          break;
      }

      // Complete pending purchases
      if (purchaseDetails.pendingCompletePurchase) {
        _inAppPurchase.completePurchase(purchaseDetails);
      }
    }
  }

  /// Handle successful purchase
  Future<void> _handleSuccessfulPurchase(
    PurchaseDetails purchaseDetails,
  ) async {
    if (purchaseDetails.productID == AppConstants.removeAdsProductId) {
      await _setProStatus(true);

      final status = purchaseDetails.status == PurchaseStatus.restored
          ? AppPurchaseResult.restored
          : AppPurchaseResult.purchased;

      onPurchaseUpdate?.call(status, null);
    }
  }

  /// Purchase remove ads
  Future<bool> purchaseRemoveAds() async {
    if (!_isAvailable) {
      debugPrint('PurchaseService: Store not available');
      onPurchaseUpdate?.call(AppPurchaseResult.error, 'Store not available');
      return false;
    }

    final product = removeAdsProduct;
    if (product == null) {
      debugPrint('PurchaseService: Remove ads product not found');
      onPurchaseUpdate?.call(AppPurchaseResult.error, 'Product not found');
      return false;
    }

    try {
      final purchaseParam = PurchaseParam(productDetails: product);
      final success = await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );

      debugPrint('PurchaseService: Purchase initiated: $success');
      return success;
    } catch (e) {
      debugPrint('PurchaseService: Purchase error: $e');
      onPurchaseUpdate?.call(AppPurchaseResult.error, e.toString());
      return false;
    }
  }

  /// Restore purchases
  Future<void> restorePurchases() async {
    if (!_isAvailable) {
      debugPrint('PurchaseService: Store not available');
      onPurchaseUpdate?.call(AppPurchaseResult.error, 'Store not available');
      return;
    }

    try {
      await _inAppPurchase.restorePurchases();
      debugPrint('PurchaseService: Restore initiated');
    } catch (e) {
      debugPrint('PurchaseService: Restore error: $e');
      onPurchaseUpdate?.call(AppPurchaseResult.error, e.toString());
    }
  }

  /// Load pro status from SharedPreferences
  Future<void> _loadProStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isPro = prefs.getBool(AppConstants.keyAdFree) ?? false;
      debugPrint('PurchaseService: Loaded pro status: $_isPro');
    } catch (e) {
      debugPrint('PurchaseService: Error loading pro status: $e');
    }
  }

  /// Set pro status and save to SharedPreferences
  Future<void> _setProStatus(bool value) async {
    _isPro = value;
    onProStatusChanged?.call(value);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.keyAdFree, value);
      debugPrint('PurchaseService: Saved pro status: $value');
    } catch (e) {
      debugPrint('PurchaseService: Error saving pro status: $e');
    }
  }

  /// Check if user is pro (for external use)
  bool checkProStatus() {
    return _isPro;
  }

  /// Dispose resources
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
  }
}
