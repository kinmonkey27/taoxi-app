import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:sp_util/sp_util.dart';

class LanguageLogic extends GetxController {
  // 支持的语言
  static const List<Locale> supportedLocales = [
    Locale('zh', 'CN'),
    Locale('en', 'US'),
  ];

  // 当前语言（响应式）
  final currentLocale = Rx<Locale>(const Locale('zh', 'CN'));

  // 获取当前语言代码
  String get currentLangCode =>
      '${currentLocale.value.languageCode}_${currentLocale.value.countryCode}';

  @override
  void onInit() {
    super.onInit();
    _loadSavedLocale();
  }

  // 加载保存的语言
  void _loadSavedLocale() async {
    final langCode = SpUtil.getString('language') ?? 'zh_CN';
    currentLocale(Locale(langCode.split('_')[0], langCode.split('_')[1]));
  }

  // 切换语言
  void changeLanguage(String langCode) {
    final parts = langCode.split('_');
    final newLocale = Locale(parts[0], parts[1]);
    if (supportedLocales.contains(newLocale)) {
      currentLocale.value = newLocale;
      Get.updateLocale(newLocale);
      SpUtil.putString('language', langCode);
    }
  }
}
