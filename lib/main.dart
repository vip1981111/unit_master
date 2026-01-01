import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';

import 'providers/settings_provider.dart';
import 'providers/conversion_provider.dart';
import 'screens/home_screen.dart';
import 'services/ad_service.dart';
import 'services/purchase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize settings provider
  final settingsProvider = SettingsProvider();
  await settingsProvider.loadSettings();

  // Initialize purchase service (skip on web)
  final purchaseService = PurchaseService();
  if (!kIsWeb) {
    await purchaseService.initialize();
  }

  // Initialize ad service with pro status check (skip on web)
  final adService = AdService();
  if (!kIsWeb) {
    await adService.initialize(
      isProUser: () => settingsProvider.isAdFree,
    );
  }

  // Link purchase service to settings provider
  purchaseService.onProStatusChanged = (isPro) {
    settingsProvider.setAdFree(isPro);
    if (!kIsWeb) {
      adService.updateProStatus(() => isPro);
    }
  };

  runApp(UnitMasterApp(settingsProvider: settingsProvider));
}

class UnitMasterApp extends StatelessWidget {
  final SettingsProvider settingsProvider;

  const UnitMasterApp({super.key, required this.settingsProvider});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settingsProvider),
        ChangeNotifierProvider(create: (_) => ConversionProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            title: 'Unit Master',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              cardTheme: CardThemeData(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 0,
              ),
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              cardTheme: CardThemeData(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                elevation: 0,
              ),
            ),
            themeMode: settings.themeMode,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
            ],
            locale: Locale(settings.language),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
