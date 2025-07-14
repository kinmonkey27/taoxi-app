import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/boss/boss_logic.dart';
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
        title: const Text('系统设置'),
      ),
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
        ),
        clipBehavior: Clip.hardEdge,
        child: ListView(
          children: [
            settingsTile('支付设置', '',
                onTap: () => Get.toNamed(AppRoutes.paySettingsPage)),
            const DividerLine(),
            settingsTile('协议', '',
                onTap: () => Get.toNamed(AppRoutes.protocolPage)),
            const DividerLine(),
            settingsTile('多语言', '简体中文', onTap: () {}),
            const DividerLine(),
            Obx(
              () => settingsTile(
                '版本与更新',
                download.version.value == download.versionModel.value!.version
                    ? '已是最新版本 V ${download.version.value}'
                    : '有新版本 V ${download.versionModel.value!.version}',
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
                var confirm = await Get.dialog(CustomDialog(title: '确定要退出吗？'));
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
                  '退出登录',
                  style: TextStyle(
                    fontSize: 16.w,
                    color: Color(0xff999999),
                  ),
                ),
              ),
            ),
            Text(
              '当前版本 V ${download.version.value}',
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
