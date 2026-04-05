import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/storage_helper.dart';

@lazySingleton
class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en', 'US');

  Locale get locale => _locale;

  LocaleProvider() {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final languageCode = StorageHelper.getString('${AppConstants.localeKey}_language');
    final countryCode = StorageHelper.getString('${AppConstants.localeKey}_country');
    
    if (languageCode != null) {
      _locale = Locale(languageCode, countryCode);
      notifyListeners();
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;
    
    _locale = locale;
    await StorageHelper.setString('${AppConstants.localeKey}_language', locale.languageCode);
    if (locale.countryCode != null) {
      await StorageHelper.setString('${AppConstants.localeKey}_country', locale.countryCode!);
    }
    notifyListeners();
  }

  Future<void> setEnglish() async {
    await setLocale(const Locale('en', 'US'));
  }

  Future<void> setChinese() async {
    await setLocale(const Locale('zh', 'CN'));
  }

  String get currentLanguageName {
    switch (_locale.languageCode) {
      case 'en':
        return 'English';
      case 'zh':
        return '中文';
      default:
        return 'English';
    }
  }

  List<Locale> get supportedLocales => const [
    Locale('en', 'US'),
    Locale('zh', 'CN'),
  ];
}
