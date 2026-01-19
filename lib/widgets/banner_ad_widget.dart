import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../services/ad_service.dart';

// ============================================================
// TEMPORARY: Ads disabled for screenshots - set to false to re-enable
// ============================================================
const bool _adsDisabledForScreenshots = true;
// ============================================================

/// Widget for displaying banner ads
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  final AdService _adService = AdService();
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  Future<void> _loadAd() async {
    // Check if user is pro - don't show ads
    final settings = context.read<SettingsProvider>();
    if (settings.isAdFree) {
      return;
    }

    // Use the ad service banner if available
    if (_adService.isBannerLoaded && _adService.bannerAd != null) {
      setState(() {
        _bannerAd = _adService.bannerAd;
        _isLoaded = true;
      });
    } else {
      // Wait a bit and try again
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && _adService.isBannerLoaded && _adService.bannerAd != null) {
        setState(() {
          _bannerAd = _adService.bannerAd;
          _isLoaded = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Don't show ads when disabled for screenshots
    if (_adsDisabledForScreenshots) {
      return const SizedBox.shrink();
    }

    final settings = context.watch<SettingsProvider>();

    // Don't show ads for pro users
    if (settings.isAdFree) {
      return const SizedBox.shrink();
    }

    // Show placeholder while loading
    if (!_isLoaded || _bannerAd == null) {
      return Container(
        height: 60,
        width: double.infinity,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            'Ad',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    // Show actual ad
    return Container(
      height: 60,
      width: double.infinity,
      margin: const EdgeInsets.all(8),
      alignment: Alignment.center,
      child: AdWidget(ad: _bannerAd!),
    );
  }
}

/// Stateless version that uses AdService directly
class SimpleBannerAdWidget extends StatelessWidget {
  const SimpleBannerAdWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Don't show ads when disabled for screenshots
    if (_adsDisabledForScreenshots) {
      return const SizedBox.shrink();
    }

    final settings = context.watch<SettingsProvider>();
    final adService = AdService();

    // Don't show ads for pro users
    if (settings.isAdFree) {
      return const SizedBox.shrink();
    }

    // Show placeholder if ad not loaded
    if (!adService.isBannerLoaded || adService.bannerAd == null) {
      return Container(
        height: 60,
        width: double.infinity,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            'Ad',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    // Show actual ad
    return Container(
      height: 60,
      width: double.infinity,
      margin: const EdgeInsets.all(8),
      alignment: Alignment.center,
      child: AdWidget(ad: adService.bannerAd!),
    );
  }
}
