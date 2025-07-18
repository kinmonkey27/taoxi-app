import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sp_util/sp_util.dart';

class LanguageLogic extends GetxController {
  // 当前语言状态（响应式）
  final Rx<Locale> _currentLocale = Rx<Locale>(const Locale('zh', 'CN'));

  // 获取当前语言
  Locale get currentLocale => _currentLocale.value;

  // 支持的语言列表
  final List<Locale> supportedLocales = const [
    Locale('zh', 'CN'),
    Locale('en', 'US'),
  ];

  @override
  void onInit() {
    super.onInit();
    _loadSavedLocale(); // 初始化时加载保存的语言
  }

  // 从 SharedPreferences 加载语言
  void _loadSavedLocale() async {
    String? savedLang = SpUtil.getString('language');
    if (savedLang != null) {
      Locale savedLocale = _getLocaleFromString(savedLang);
      if (supportedLocales.contains(savedLocale)) {
        _currentLocale.value = savedLocale;
      }
    }
  }

  // 根据字符串获取 Locale
  Locale _getLocaleFromString(String lang) {
    switch (lang) {
      case 'zh_CN':
        return const Locale('zh', 'CN');
      case 'en_US':
        return const Locale('en', 'US');
      default:
        return const Locale('zh', 'CN');
    }
  }

  // 切换语言
  void changeLanguage(String langCode) {
    Locale newLocale = _getLocaleFromString(langCode);
    if (supportedLocales.contains(newLocale)) {
      _currentLocale.value = newLocale;
      Get.updateLocale(newLocale); // 更新 GetX 的全局 locale
      SpUtil.putString('language', langCode); // 保存到 SharedPreferences
    }
  }

  // 获取当前语言代码
  String getCurrentLangCode() {
    return '${_currentLocale.value.languageCode}_${_currentLocale.value.countryCode}';
  }
}
