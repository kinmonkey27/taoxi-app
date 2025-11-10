import 'package:boss_im/widget/dialog.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/rowTile.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatelessWidget {
  // final user = Get.find<UserLogic>();
  // final download = Get.find<DownloadLogic>();

  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('me.settings'.tr),
      ),
      body: SettingView(
        children: [
          RowTile(
            title: 'settings.profile'.tr,
            onTap: () => Get.toNamed(AppRoutes.infoPage),
          ),
          const DividerLine(),
          RowTile(
            title: 'settings.accountSecurity'.tr,
            onTap: () => Get.toNamed(AppRoutes.accountPage),
          ),
          const DividerLine(),
          // RowTile(
          //   title: 'settings.language'.tr,
          //   onTap: () => Get.toNamed(AppRoutes.languagePage),
          // ),
          // const DividerLine(),
          RowTile(
            title: 'settings.agreements'.tr,
            onTap: () => Get.toNamed(AppRoutes.protocolPage),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: GestureDetector(
          onTap: logoutDialog,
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
              'btn.logout'.tr,
              style: TextStyle(
                fontSize: 16.w,
                color: Color(0xff999999),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
