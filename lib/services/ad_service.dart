import 'dart:io';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../utils/constants.dart';

/// Service for managing advertisements
class AdService {
  // Singleton instance
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  // ============================================================
  // TEMPORARY: Ads disabled for screenshots - set to false to re-enable
  // ============================================================
  static const bool _adsDisabled = true;
  // ============================================================

  // Ad instances
  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;

  // State
  bool _isInitialized = false;
  bool _isBannerLoaded = false;
  bool _isInterstitialLoaded = false;
  int _conversionCount = 0;

  // Pro status callback
  bool Function()? _isProUser;

  // Getters
  bool get isInitialized => _isInitialized;
  bool get isBannerLoaded => _isBannerLoaded;
  bool get isInterstitialLoaded => _isInterstitialLoaded;
  BannerAd? get bannerAd => _bannerAd;

  /// Request App Tracking Transparency permission (iOS only)
  Future<void> requestTrackingAuthorization() async {
    if (!Platform.isIOS) return;

    try {
      // Check current status first
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;
      debugPrint('AdService: Current ATT status: $status');

      // Only request if not determined yet
      if (status == TrackingStatus.notDetermined) {
        // Wait a bit for the app to be ready (required by Apple)
        await Future.delayed(const Duration(milliseconds: 500));

        final newStatus = await AppTrackingTransparency.requestTrackingAuthorization();
        debugPrint('AdService: ATT request result: $newStatus');
      }
    } catch (e) {
      debugPrint('AdService: ATT request error: $e');
    }
  }

  /// Initialize the ad service
  Future<void> initialize({bool Function()? isProUser}) async {
    if (_isInitialized) return;

    _isProUser = isProUser;

    // Skip if ads are disabled (for screenshots)
    if (_adsDisabled) {
      debugPrint('AdService: Ads disabled for screenshots');
      _isInitialized = true;
      return;
    }

    // Skip initialization on web platform
    if (kIsWeb) {
      debugPrint('AdService: Skipping initialization on web platform');
      _isInitialized = true;
      return;
    }

    // Skip if pro user
    if (_isProUser?.call() ?? false) {
      debugPrint('AdService: Pro user, skipping ad initialization');
      _isInitialized = true;
      return;
    }

    try {
      // Request ATT permission on iOS before initializing ads
      await requestTrackingAuthorization();

      // Initialize Mobile Ads SDK
      final initStatus = await MobileAds.instance.initialize();

      // Log adapter status
      initStatus.adapterStatuses.forEach((key, value) {
        debugPrint('AdService: Adapter $key: ${value.state}');
      });

      _isInitialized = true;
      debugPrint('AdService: Initialized successfully');

      // Pre-load ads
      await Future.delayed(const Duration(milliseconds: 500));
      await loadBannerAd();
      await loadInterstitialAd();
    } catch (e) {
      debugPrint('AdService: Initialization error: $e');
      _isInitialized = true; // Mark as initialized to prevent retry loops
    }
  }

  /// Get banner ad unit ID based on platform
  String get _bannerAdUnitId {
    return AppConstants.bannerAdUnitId;
  }

  /// Get interstitial ad unit ID based on platform
  String get _interstitialAdUnitId {
    return AppConstants.interstitialAdUnitId;
  }

  /// Load banner ad
  Future<void> loadBannerAd() async {
    // Skip if ads disabled
    if (_adsDisabled) return;

    // Skip on web platform
    if (kIsWeb) return;

    // Don't load if pro user
    if (_isProUser?.call() ?? false) {
      debugPrint('AdService: Pro user, skipping banner ad');
      return;
    }

    if (!_isInitialized) {
      debugPrint('AdService: Not initialized, cannot load banner');
      return;
    }

    // Dispose existing banner
    _bannerAd?.dispose();
    _isBannerLoaded = false;

    _bannerAd = BannerAd(
      adUnitId: _bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('AdService: Banner ad loaded');
          _isBannerLoaded = true;
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('AdService: Banner ad failed to load: ${error.message}');
          ad.dispose();
          _bannerAd = null;
          _isBannerLoaded = false;
        },
        onAdOpened: (ad) {
          debugPrint('AdService: Banner ad opened');
        },
        onAdClosed: (ad) {
          debugPrint('AdService: Banner ad closed');
        },
      ),
    );

    try {
      await _bannerAd!.load();
    } catch (e) {
      debugPrint('AdService: Error loading banner ad: $e');
    }
  }

  /// Load interstitial ad
  Future<void> loadInterstitialAd() async {
    // Skip if ads disabled
    if (_adsDisabled) return;

    // Skip on web platform
    if (kIsWeb) return;

    // Don't load if pro user
    if (_isProUser?.call() ?? false) {
      debugPrint('AdService: Pro user, skipping interstitial ad');
      return;
    }

    if (!_isInitialized) {
      debugPrint('AdService: Not initialized, cannot load interstitial');
      return;
    }

    try {
      await InterstitialAd.load(
        adUnitId: _interstitialAdUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            debugPrint('AdService: Interstitial ad loaded');
            _interstitialAd = ad;
            _isInterstitialLoaded = true;

            // Set callbacks
            _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (ad) {
                debugPrint('AdService: Interstitial ad dismissed');
                ad.dispose();
                _interstitialAd = null;
                _isInterstitialLoaded = false;
                // Reload for next time
                loadInterstitialAd();
              },
              onAdFailedToShowFullScreenContent: (ad, error) {
                debugPrint('AdService: Interstitial ad failed to show: ${error.message}');
                ad.dispose();
                _interstitialAd = null;
                _isInterstitialLoaded = false;
                // Reload for next time
                loadInterstitialAd();
              },
            );
          },
          onAdFailedToLoad: (error) {
            debugPrint('AdService: Interstitial ad failed to load: ${error.message}');
            _isInterstitialLoaded = false;
          },
        ),
      );
    } catch (e) {
      debugPrint('AdService: Error loading interstitial ad: $e');
    }
  }

  /// Record a conversion and show interstitial if threshold reached
  Future<bool> recordConversion() async {
    // Don't show ads if pro user
    if (_isProUser?.call() ?? false) {
      return false;
    }

    _conversionCount++;
    debugPrint('AdService: Conversion count: $_conversionCount');

    if (_conversionCount >= AppConstants.interstitialAdFrequency) {
      _conversionCount = 0;
      return await showInterstitialAd();
    }

    return false;
  }

  /// Show interstitial ad
  Future<bool> showInterstitialAd() async {
    // Don't show if pro user
    if (_isProUser?.call() ?? false) {
      debugPrint('AdService: Pro user, not showing interstitial');
      return false;
    }

    if (!_isInterstitialLoaded || _interstitialAd == null) {
      debugPrint('AdService: Interstitial not loaded, cannot show');
      // Try to load for next time
      loadInterstitialAd();
      return false;
    }

    try {
      await _interstitialAd!.show();
      return true;
    } catch (e) {
      debugPrint('AdService: Error showing interstitial: $e');
      return false;
    }
  }

  /// Update pro status (call when purchase status changes)
  void updateProStatus(bool Function() isProUser) {
    _isProUser = isProUser;

    // If now pro, dispose ads
    if (_isProUser?.call() ?? false) {
      disposeBannerAd();
      disposeInterstitialAd();
    }
  }

  /// Dispose banner ad
  void disposeBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _isBannerLoaded = false;
  }

  /// Dispose interstitial ad
  void disposeInterstitialAd() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isInterstitialLoaded = false;
  }

  /// Dispose all ads
  void dispose() {
    disposeBannerAd();
    disposeInterstitialAd();
  }

  /// Reset conversion counter
  void resetConversionCount() {
    _conversionCount = 0;
  }
}
