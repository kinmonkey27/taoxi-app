import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final download = Get.find<DownloadLogic>();

  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: Text('settings'.tr),
      ),
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
        ),
        clipBehavior: Clip.hardEdge,
        child: ListView(
          children: [
            settingsTile('paymentSettings'.tr, '',
                onTap: () => Get.toNamed(AppRoutes.paySettingsPage)),
            const DividerLine(),
            settingsTile('agreements'.tr, '',
                onTap: () => Get.toNamed(AppRoutes.protocolPage)),
            const DividerLine(),
            settingsTile('languageSettings'.tr, 'simplifiedChinese'.tr,
                onTap: () => Get.toNamed(AppRoutes.languagePage)),
            const DividerLine(),
            Obx(
              () => settingsTile(
                'versionUpdate'.tr,
                download.version.value == download.versionModel.value!.version
                    ? 'latestVersion'.trArgs([download.version.value])
                    : 'newVersionAvailable'
                        .trArgs([download.versionModel.value!.version]),
                onTap: () => download.versionDialog(),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () async {
                var confirm = await Get.dialog(CustomDialog(title: 'exit'.tr));
                if (confirm == true) {
                  user.logout();
                }
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                height: 44.h,
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                width: double.infinity,
                child: Text(
                  'logout'.tr,
                  style: TextStyle(
                    fontSize: 16.w,
                    color: Color(0xff999999),
                  ),
                ),
              ),
            ),
            Text(
              'currentVersion'.trArgs([download.version.value]),
              style: TextStyle(color: Color(0xff999999), fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingsTile(String title, String subtitle,
      {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Color(0xffffffff),
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Text(title),
            const Spacer(),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Color(0xff666666)),
            ),
            SizedBox(width: 4.w),
            Image.asset(
              'assets/images/icons/navigate.png',
              width: 14,
            ),
          ],
        ),
      ),
    );
  }
}
