import 'package:flutter/material.dart';
import 'locales/en/app_strings.dart';
import 'locales/strings.dart';
import 'locales/zh/app_strings.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('en'), Locale('zh')];

  static const delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    assert(localizations != null, 'AppLocalizations not found in context');
    return localizations!;
  }

  AppStrings get _strings =>
      locale.languageCode == 'zh' ? zhAppStrings : enAppStrings;

  String get appTitle => _strings.appTitle;
  String get navWeather => _strings.navWeather;
  String get navRouteWeather => _strings.navRouteWeather;
  String get navCity => _strings.navCity;
  String get navSettings => _strings.navSettings;
  String get weatherHomeSubtitle => _strings.weatherHomeSubtitle;
  String get weatherMapCardTitle => _strings.weatherMapCardTitle;
  String get weatherMapCardSubtitle => _strings.weatherMapCardSubtitle;
  String get minuteRainCardTitle => _strings.minuteRainCardTitle;
  String get minuteRainCardSubtitle => _strings.minuteRainCardSubtitle;
  String get heroTitle => _strings.heroTitle;
  String get heroSubtitle => _strings.heroSubtitle;
  String get routeWeatherTitle => _strings.routeWeatherTitle;
  String get routeWeatherSubtitle => _strings.routeWeatherSubtitle;
  String get originLabel => _strings.originLabel;
  String get originHint => _strings.originHint;
  String get destinationLabel => _strings.destinationLabel;
  String get destinationHint => _strings.destinationHint;
  String get routeSummaryTitle => _strings.routeSummaryTitle;
  String get routeSummaryPlaceholder => _strings.routeSummaryPlaceholder;
  String get cityTitle => _strings.cityTitle;
  String get citySubtitle => _strings.citySubtitle;
  String get citySearchHint => _strings.citySearchHint;
  String get cityCardSummary => _strings.cityCardSummary;
  String get settingsTitle => _strings.settingsTitle;
  String get settingsSubtitle => _strings.settingsSubtitle;
  String get settingsUnitsTitle => _strings.settingsUnitsTitle;
  String get settingsUnitsSubtitle => _strings.settingsUnitsSubtitle;
  String get settingsNotificationsTitle => _strings.settingsNotificationsTitle;
  String get settingsNotificationsSubtitle =>
      _strings.settingsNotificationsSubtitle;
  String get settingsProvidersTitle => _strings.settingsProvidersTitle;
  String get settingsProvidersSubtitle => _strings.settingsProvidersSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales.any(
      (supportedLocale) => supportedLocale.languageCode == locale.languageCode,
    );
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
