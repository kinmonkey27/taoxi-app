import 'package:boss_im/getX/language_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguagePage extends StatelessWidget {
  final logic = Get.find<LanguageLogic>();

  LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('languageSettings'.tr)),
      body: Obx(() {
        return ListView(
          children: [
            _buildLanguageItem('简体中文', 'zh_CN', logic),
            _buildLanguageItem('English', 'en_US', logic),
          ],
        );
      }),
    );
  }

  Widget _buildLanguageItem(
      String title, String langCode, LanguageLogic logic) {
    bool isSelected = logic.getCurrentLangCode() == langCode;

    return GestureDetector(
      onTap: () => logic.changeLanguage(langCode),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0x202455FF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            if (isSelected) const Icon(Icons.check, color: Color(0xff2455FF)),
          ],
        ),
      ),
    );
  }
}
