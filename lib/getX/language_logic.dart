import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sp_util/sp_util.dart';

class LanguageLogic extends GetxController {
  static const List<Locale> supportedLocales = [
    Locale('zh', 'CN'),
    Locale('en', 'US'),
  ];

  final currentLocale = Rx<Locale>(const Locale('zh', 'CN'));

  String get currentLangCode =>
      '${currentLocale.value.languageCode}_${currentLocale.value.countryCode}';

  @override
  void onReady() {
    _loadSavedLocale();
    super.onReady();
  }

  void _loadSavedLocale() async {
    String langCode = SpUtil.getString('language') ?? 'zh_CN';
    final parts = langCode.split('_');

    if (parts.length >= 2) {
      final newLocale = Locale(parts[0], parts[1]);
      if (supportedLocales.contains(newLocale)) {
        currentLocale.value = newLocale;
        Get.updateLocale(newLocale);
        return;
      }
    }

    _setDefaultLocale();
  }

  void _setDefaultLocale() {
    currentLocale.value = const Locale('zh', 'CN');
    Get.updateLocale(const Locale('zh', 'CN'));
    SpUtil.putString('language', 'zh_CN');
  }

  void changeLanguage(String langCode) {
    final parts = langCode.split('_');
    if (parts.length < 2) return;

    final newLocale = Locale(parts[0], parts[1]);
    if (supportedLocales.contains(newLocale)) {
      currentLocale.value = newLocale;
      Get.updateLocale(newLocale);
      SpUtil.putString('language', langCode);
    }
  }
}
