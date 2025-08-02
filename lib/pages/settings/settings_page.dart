import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/rowTile.dart';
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
      appBar: AppBar(
        title: Text('settings'.tr),
      ),
      body: SettingView(
        children: [
          RowTile(
            title: '个人资料',
            onTap: () => Get.toNamed(AppRoutes.infoPage),
          ),
          const DividerLine(),
          RowTile(
            title: '账号与安全',
            onTap: () => Get.toNamed(AppRoutes.accountPage),
          ),
          const DividerLine(),
          RowTile(
            title: '支付设置',
            onTap: () => Get.toNamed(AppRoutes.paySettingsPage),
          ),
          const DividerLine(),
          RowTile(
            title: '协议',
            onTap: () => Get.toNamed(AppRoutes.protocolPage),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: GestureDetector(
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
      ),
    );
  }
}
