import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'AllMeasure'**
  String get appTitle;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @converter.
  ///
  /// In en, this message translates to:
  /// **'Converter'**
  String get converter;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @enterValue.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get enterValue;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @convert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get convert;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get copied;

  /// No description provided for @removeAds.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get removeAds;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @decimalPlaces.
  ///
  /// In en, this message translates to:
  /// **'Decimal Places'**
  String get decimalPlaces;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @pro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get pro;

  /// No description provided for @getPro.
  ///
  /// In en, this message translates to:
  /// **'Get Pro'**
  String get getPro;

  /// No description provided for @removeAdsDescription.
  ///
  /// In en, this message translates to:
  /// **'Remove all ads from the app'**
  String get removeAdsDescription;

  /// No description provided for @selectUnit.
  ///
  /// In en, this message translates to:
  /// **'Select unit'**
  String get selectUnit;

  /// No description provided for @swap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swap;

  /// No description provided for @formula.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get formula;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @unitConverter.
  ///
  /// In en, this message translates to:
  /// **'Unit Converter'**
  String get unitConverter;

  /// No description provided for @meter.
  ///
  /// In en, this message translates to:
  /// **'Meter'**
  String get meter;

  /// No description provided for @kilometer.
  ///
  /// In en, this message translates to:
  /// **'Kilometer'**
  String get kilometer;

  /// No description provided for @centimeter.
  ///
  /// In en, this message translates to:
  /// **'Centimeter'**
  String get centimeter;

  /// No description provided for @millimeter.
  ///
  /// In en, this message translates to:
  /// **'Millimeter'**
  String get millimeter;

  /// No description provided for @mile.
  ///
  /// In en, this message translates to:
  /// **'Mile'**
  String get mile;

  /// No description provided for @yard.
  ///
  /// In en, this message translates to:
  /// **'Yard'**
  String get yard;

  /// No description provided for @foot.
  ///
  /// In en, this message translates to:
  /// **'Foot'**
  String get foot;

  /// No description provided for @inch.
  ///
  /// In en, this message translates to:
  /// **'Inch'**
  String get inch;

  /// No description provided for @kilogram.
  ///
  /// In en, this message translates to:
  /// **'Kilogram'**
  String get kilogram;

  /// No description provided for @gram.
  ///
  /// In en, this message translates to:
  /// **'Gram'**
  String get gram;

  /// No description provided for @milligram.
  ///
  /// In en, this message translates to:
  /// **'Milligram'**
  String get milligram;

  /// No description provided for @pound.
  ///
  /// In en, this message translates to:
  /// **'Pound'**
  String get pound;

  /// No description provided for @ounce.
  ///
  /// In en, this message translates to:
  /// **'Ounce'**
  String get ounce;

  /// No description provided for @ton.
  ///
  /// In en, this message translates to:
  /// **'Ton'**
  String get ton;

  /// No description provided for @celsius.
  ///
  /// In en, this message translates to:
  /// **'Celsius'**
  String get celsius;

  /// No description provided for @fahrenheit.
  ///
  /// In en, this message translates to:
  /// **'Fahrenheit'**
  String get fahrenheit;

  /// No description provided for @kelvin.
  ///
  /// In en, this message translates to:
  /// **'Kelvin'**
  String get kelvin;

  /// No description provided for @squareMeter.
  ///
  /// In en, this message translates to:
  /// **'Square Meter'**
  String get squareMeter;

  /// No description provided for @squareKilometer.
  ///
  /// In en, this message translates to:
  /// **'Square Kilometer'**
  String get squareKilometer;

  /// No description provided for @squareFoot.
  ///
  /// In en, this message translates to:
  /// **'Square Foot'**
  String get squareFoot;

  /// No description provided for @squareYard.
  ///
  /// In en, this message translates to:
  /// **'Square Yard'**
  String get squareYard;

  /// No description provided for @acre.
  ///
  /// In en, this message translates to:
  /// **'Acre'**
  String get acre;

  /// No description provided for @hectare.
  ///
  /// In en, this message translates to:
  /// **'Hectare'**
  String get hectare;

  /// No description provided for @liter.
  ///
  /// In en, this message translates to:
  /// **'Liter'**
  String get liter;

  /// No description provided for @milliliter.
  ///
  /// In en, this message translates to:
  /// **'Milliliter'**
  String get milliliter;

  /// No description provided for @cubicMeter.
  ///
  /// In en, this message translates to:
  /// **'Cubic Meter'**
  String get cubicMeter;

  /// No description provided for @gallon.
  ///
  /// In en, this message translates to:
  /// **'Gallon'**
  String get gallon;

  /// No description provided for @quart.
  ///
  /// In en, this message translates to:
  /// **'Quart'**
  String get quart;

  /// No description provided for @pint.
  ///
  /// In en, this message translates to:
  /// **'Pint'**
  String get pint;

  /// No description provided for @cup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get cup;

  /// No description provided for @meterPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Meter/Second'**
  String get meterPerSecond;

  /// No description provided for @kilometerPerHour.
  ///
  /// In en, this message translates to:
  /// **'Kilometer/Hour'**
  String get kilometerPerHour;

  /// No description provided for @milePerHour.
  ///
  /// In en, this message translates to:
  /// **'Mile/Hour'**
  String get milePerHour;

  /// No description provided for @knot.
  ///
  /// In en, this message translates to:
  /// **'Knot'**
  String get knot;

  /// No description provided for @footPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Foot/Second'**
  String get footPerSecond;

  /// No description provided for @second.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get second;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @bit.
  ///
  /// In en, this message translates to:
  /// **'Bit'**
  String get bit;

  /// No description provided for @byte.
  ///
  /// In en, this message translates to:
  /// **'Byte'**
  String get byte;

  /// No description provided for @kilobyte.
  ///
  /// In en, this message translates to:
  /// **'Kilobyte'**
  String get kilobyte;

  /// No description provided for @megabyte.
  ///
  /// In en, this message translates to:
  /// **'Megabyte'**
  String get megabyte;

  /// No description provided for @gigabyte.
  ///
  /// In en, this message translates to:
  /// **'Gigabyte'**
  String get gigabyte;

  /// No description provided for @terabyte.
  ///
  /// In en, this message translates to:
  /// **'Terabyte'**
  String get terabyte;

  /// No description provided for @petabyte.
  ///
  /// In en, this message translates to:
  /// **'Petabyte'**
  String get petabyte;

  /// No description provided for @purchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase successful! Ads removed.'**
  String get purchaseSuccess;

  /// No description provided for @restoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored successfully!'**
  String get restoreSuccess;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'\$2.99'**
  String get price;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @restoringPurchases.
  ///
  /// In en, this message translates to:
  /// **'Restoring purchases...'**
  String get restoringPurchases;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out AllMeasure - the best unit converter app!'**
  String get shareMessage;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed. Please try again.'**
  String get purchaseFailed;

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No products available.'**
  String get noProductsFound;

  /// No description provided for @storeNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Store not available.'**
  String get storeNotAvailable;

  /// No description provided for @unlockAdFreeExperience.
  ///
  /// In en, this message translates to:
  /// **'Unlock ad-free experience'**
  String get unlockAdFreeExperience;

  /// No description provided for @featureNoAds.
  ///
  /// In en, this message translates to:
  /// **'No more annoying ads'**
  String get featureNoAds;

  /// No description provided for @featureFasterExperience.
  ///
  /// In en, this message translates to:
  /// **'Faster & smoother experience'**
  String get featureFasterExperience;

  /// No description provided for @featureSupportDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Support the developer'**
  String get featureSupportDeveloper;

  /// No description provided for @featureLifetimeAccess.
  ///
  /// In en, this message translates to:
  /// **'Lifetime access'**
  String get featureLifetimeAccess;

  /// No description provided for @oneTimePurchase.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase'**
  String get oneTimePurchase;

  /// No description provided for @purchaseNow.
  ///
  /// In en, this message translates to:
  /// **'Purchase Now'**
  String get purchaseNow;

  /// No description provided for @watchAdToRemoveAds.
  ///
  /// In en, this message translates to:
  /// **'Watch ad to remove ads temporarily'**
  String get watchAdToRemoveAds;

  /// No description provided for @adsTemporarilyHidden.
  ///
  /// In en, this message translates to:
  /// **'Ads temporarily hidden. Enjoy!'**
  String get adsTemporarilyHidden;

  /// No description provided for @adNotReady.
  ///
  /// In en, this message translates to:
  /// **'Ad not ready. Try again later.'**
  String get adNotReady;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
