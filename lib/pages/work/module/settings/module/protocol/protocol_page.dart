import 'package:boss_im/components/divider.dart';
import 'package:boss_im/pages/work/module/settings/module/protocol/protocol_detail_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProtocolPage extends StatelessWidget {
  const ProtocolPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('协议'),
      ),
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
        ),
        clipBehavior: Clip.hardEdge,
        child: ListView(
          children: [
            settingsTile('隐私协议', '', onTap: () {
              Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: Protocol(code: 'policy'));
            }),
            const DividerLine(),
            settingsTile('用户协议', '', onTap: () {
              Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: Protocol(code: 'user_agreet'));
            }),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.logoffAccountPage),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Color(0xffffffff),
              borderRadius: BorderRadius.circular(22),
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
              '注销账户',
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

  Widget settingsTile(String title, String subtitle,
      {required VoidCallback onTap}) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          color: Color(0xffffffff),
          padding: EdgeInsets.all(16),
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
        ));
  }
}
