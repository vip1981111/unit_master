import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/settings_provider.dart';
import '../services/purchase_service.dart';
import '../services/ad_service.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final PurchaseService _purchaseService = PurchaseService();
  final AdService _adService = AdService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _setupPurchaseCallbacks();
  }

  void _setupPurchaseCallbacks() {
    _purchaseService.onPurchaseUpdate = (status, message) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      switch (status) {
        case AppPurchaseResult.purchased:
          _handlePurchaseSuccess();
          break;
        case AppPurchaseResult.restored:
          _handleRestoreSuccess();
          break;
        case AppPurchaseResult.error:
          _showErrorMessage(message ?? 'Purchase failed');
          break;
        case AppPurchaseResult.canceled:
          // User canceled, no message needed
          break;
        case AppPurchaseResult.pending:
          // Show loading state
          setState(() {
            _isLoading = true;
          });
          break;
      }
    };

    _purchaseService.onProStatusChanged = (isPro) {
      if (!mounted) return;
      // Update settings provider
      context.read<SettingsProvider>().setAdFree(isPro);
      // Update ad service
      _adService.updateProStatus(() => isPro);
    };
  }

  void _handlePurchaseSuccess() {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.purchaseSuccess),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleRestoreSuccess() {
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.restoreSuccess),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: Stack(
        children: [
          ListView(
            children: [
              // General Section
              _SectionHeader(title: l10n.general),

              // Language
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                subtitle: Text(settings.language == 'en' ? l10n.english : l10n.arabic),
                onTap: () => _showLanguageDialog(context, settings, l10n),
              ),

              // Appearance
              ListTile(
                leading: const Icon(Icons.palette),
                title: Text(l10n.appearance),
                subtitle: Text(_getThemeModeText(settings.themeMode, l10n)),
                onTap: () => _showThemeDialog(context, settings, l10n),
              ),

              // Decimal Places
              ListTile(
                leading: const Icon(Icons.numbers),
                title: Text(l10n.decimalPlaces),
                subtitle: Text('${settings.decimalPlaces}'),
                onTap: () => _showDecimalPlacesDialog(context, settings, l10n),
              ),

              const Divider(),

              // Pro Section
              _SectionHeader(title: l10n.pro),

              // Remove Ads
              ListTile(
                leading: Icon(
                  Icons.workspace_premium,
                  color: settings.isAdFree ? Colors.amber : null,
                ),
                title: Text(l10n.removeAds),
                subtitle: Text(
                  settings.isAdFree
                      ? l10n.purchaseSuccess
                      : '${l10n.removeAdsDescription} - ${_purchaseService.proPrice}',
                ),
                trailing: settings.isAdFree
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : Text(
                        _purchaseService.proPrice,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                onTap: settings.isAdFree ? null : () => _handlePurchase(context),
              ),

              // Restore Purchases
              ListTile(
                leading: const Icon(Icons.restore),
                title: Text(l10n.restorePurchases),
                onTap: () => _handleRestore(context),
              ),

              const Divider(),

              // About Section
              _SectionHeader(title: l10n.about),

              // Rate App
              ListTile(
                leading: const Icon(Icons.star),
                title: Text(l10n.rateApp),
                onTap: () => _handleRateApp(context),
              ),

              // Share App
              ListTile(
                leading: const Icon(Icons.share),
                title: Text(l10n.shareApp),
                onTap: () => _handleShareApp(context),
              ),

              // Contact Us
              ListTile(
                leading: const Icon(Icons.email),
                title: Text(l10n.contactUs),
                subtitle: Text(AppConstants.supportEmail),
                onTap: () => _handleContactUs(context),
              ),

              // Version
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.version),
                subtitle: Text('${AppConstants.appVersion} (${AppConstants.appBuildNumber})'),
              ),

              const SizedBox(height: 32),
            ],
          ),
          // Loading overlay
          if (_isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  String _getThemeModeText(ThemeMode mode, AppLocalizations l10n) {
    switch (mode) {
      case ThemeMode.light:
        return l10n.lightMode;
      case ThemeMode.dark:
        return l10n.darkMode;
      case ThemeMode.system:
        return l10n.systemMode;
    }
  }

  void _showLanguageDialog(
    BuildContext context,
    SettingsProvider settings,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.language),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text(l10n.english),
              value: 'en',
              groupValue: settings.language,
              onChanged: (value) {
                settings.setLanguage(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text(l10n.arabic),
              value: 'ar',
              groupValue: settings.language,
              onChanged: (value) {
                settings.setLanguage(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showThemeDialog(
    BuildContext context,
    SettingsProvider settings,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.appearance),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<ThemeMode>(
              title: Text(l10n.lightMode),
              value: ThemeMode.light,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.darkMode),
              value: ThemeMode.dark,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<ThemeMode>(
              title: Text(l10n.systemMode),
              value: ThemeMode.system,
              groupValue: settings.themeMode,
              onChanged: (value) {
                settings.setThemeMode(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDecimalPlacesDialog(
    BuildContext context,
    SettingsProvider settings,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.decimalPlaces),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final places = index + 2; // 2 to 6
            return RadioListTile<int>(
              title: Text('$places'),
              value: places,
              groupValue: settings.decimalPlaces,
              onChanged: (value) {
                settings.setDecimalPlaces(value!);
                Navigator.pop(context);
              },
            );
          }),
        ),
      ),
    );
  }

  Future<void> _handlePurchase(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.removeAds),
        content: Text(
          '${l10n.removeAdsDescription}\n\n${l10n.price}: ${_purchaseService.proPrice}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.buy),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _isLoading = true;
      });
      await _purchaseService.purchasePro();
    }
  }

  Future<void> _handleRestore(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isLoading = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.restoringPurchases)),
    );

    await _purchaseService.restorePurchases();

    // Give some time for the restore to complete
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _handleRateApp(BuildContext context) async {
    final uri = Uri.parse(AppConstants.storeUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open store')),
        );
      }
    }
  }

  void _handleShareApp(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Share.share(
      '${l10n.shareMessage}\n\n${AppConstants.storeUrl}',
      subject: AppConstants.appName,
    );
  }

  Future<void> _handleContactUs(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: AppConstants.supportEmail,
      query: 'subject=${AppConstants.appName} Feedback',
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
