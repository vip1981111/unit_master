import 'dart:io';
import 'package:flutter/material.dart';

/// Application constants and configuration
class AppConstants {
  // Prevent instantiation
  AppConstants._();

  // ==================== APP INFO ====================
  static const String appName = 'Unit Master';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  static const String bundleId = 'com.mohammedabdullah.unitmaster';

  // ==================== ADMOB IDS ====================
  // App IDs
  static const String adMobAppIdAndroid =
      'ca-app-pub-2246849300811913~7855880579';
  static const String adMobAppIdIOS = 'ca-app-pub-2246849300811913~5417419495';

  // Banner Ad Unit IDs
  static const String bannerAdUnitIdAndroid =
      'ca-app-pub-2246849300811913/3311976817';
  static const String bannerAdUnitIdIOS =
      'ca-app-pub-2246849300811913/4104337827';

  // Interstitial Ad Unit IDs
  static const String interstitialAdUnitIdAndroid =
      'ca-app-pub-2246849300811913/8988982931';
  static const String interstitialAdUnitIdIOS =
      'ca-app-pub-2246849300811913/3886691880';

  // Rewarded Ad Unit IDs
  static const String rewardedAdUnitIdAndroid =
      'ca-app-pub-2246849300811913/6036988057';
  static const String rewardedAdUnitIdIOS =
      'ca-app-pub-2246849300811913/5082999039';

  // Test Ad Unit IDs (for development)
  static const String testBannerAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/6300978111';
  static const String testBannerAdUnitIdIOS =
      'ca-app-pub-3940256099942544/2934735716';
  static const String testInterstitialAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/1033173712';
  static const String testInterstitialAdUnitIdIOS =
      'ca-app-pub-3940256099942544/4411468910';

  /// Get the appropriate banner ad unit ID based on platform and debug mode
  static String get bannerAdUnitId {
    // Use test ads in debug mode
    const bool useTestAds = false; // Production mode

    if (Platform.isAndroid) {
      return useTestAds ? testBannerAdUnitIdAndroid : bannerAdUnitIdAndroid;
    } else if (Platform.isIOS) {
      return useTestAds ? testBannerAdUnitIdIOS : bannerAdUnitIdIOS;
    }
    return '';
  }

  /// Get the appropriate interstitial ad unit ID based on platform
  static String get interstitialAdUnitId {
    const bool useTestAds = false; // Production mode

    if (Platform.isAndroid) {
      return useTestAds
          ? testInterstitialAdUnitIdAndroid
          : interstitialAdUnitIdAndroid;
    } else if (Platform.isIOS) {
      return useTestAds ? testInterstitialAdUnitIdIOS : interstitialAdUnitIdIOS;
    }
    return '';
  }

  /// Get the appropriate rewarded ad unit ID based on platform
  static String get rewardedAdUnitId {
    const bool useTestAds = false; // Production mode

    if (Platform.isAndroid) {
      return useTestAds
          ? 'ca-app-pub-3940256099942544/5224354917'
          : rewardedAdUnitIdAndroid;
    } else if (Platform.isIOS) {
      return useTestAds
          ? 'ca-app-pub-3940256099942544/1712485313'
          : rewardedAdUnitIdIOS;
    }
    return '';
  }

  // ==================== IN-APP PURCHASE ====================
  // Product ID must match exactly with App Store Connect
  static const String removeAdsProductId =
      'com.mohammedabdullah.unitMaster.removeads';
  static const double proPrice = 2.99; // USD

  // All product IDs for querying
  static const Set<String> productIds = {removeAdsProductId};

  // ==================== SHARED PREFERENCES KEYS ====================
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyAdFree = 'ad_free';
  static const String keyDecimalPlaces = 'decimal_places';
  static const String keyHapticFeedback = 'haptic_feedback';
  static const String keySoundEffects = 'sound_effects';
  static const String keyLastCategory = 'last_category';
  static const String keyFirstLaunch = 'first_launch';
  static const String keyConversionHistory = 'conversion_history';

  // ==================== CONTACT INFO ====================
  static const String supportEmail = 'vip1981.1@gmail.com';
  static const String developerName = 'Mohammed Abdullah';

  // ==================== STORE URLS ====================
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=$bundleId';
  static const String appStoreUrl =
      'https://apps.apple.com/app/id000000000'; // Replace with actual App Store ID

  /// Get the appropriate store URL based on platform
  static String get storeUrl {
    if (Platform.isAndroid) {
      return playStoreUrl;
    } else if (Platform.isIOS) {
      return appStoreUrl;
    }
    return playStoreUrl;
  }

  // ==================== UI CONSTANTS ====================
  // Colors
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color errorColor = Color(0xFFB00020);
  static const Color successColor = Color(0xFF4CAF50);

  // Category Colors
  static const Color lengthColor = Color(0xFF2196F3); // Blue
  static const Color weightColor = Color(0xFF4CAF50); // Green
  static const Color temperatureColor = Color(0xFFFF9800); // Orange
  static const Color areaColor = Color(0xFF9C27B0); // Purple
  static const Color volumeColor = Color(0xFF00BCD4); // Cyan
  static const Color speedColor = Color(0xFFF44336); // Red
  static const Color timeColor = Color(0xFFE91E63); // Pink
  static const Color dataColor = Color(0xFF607D8B); // Blue Grey

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // ==================== VALIDATION ====================
  static const int minDecimalPlaces = 2;
  static const int maxDecimalPlaces = 6;
  static const int defaultDecimalPlaces = 4;

  // ==================== AD SETTINGS ====================
  static const int interstitialAdFrequency =
      5; // Show interstitial every N conversions
  static const int bannerAdHeight = 60;
}
