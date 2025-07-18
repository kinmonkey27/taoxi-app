import 'dart:async';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

///实名认证
Future<void> authDialog() async {
  Get.bottomSheet(
    SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              '提示',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'ToEnsureAccountSecurity'.tr,
              style: TextStyle(fontSize: 15),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 44.h,
                        decoration: BoxDecoration(
                          color: Color(0xffe8e9ea),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('cancel'.tr),
                      )),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: AuthButton(
                    text: 'VerifyNow'.tr,
                    onPressed: () {
                      Get.toNamed(AppRoutes.authPage);
                    },
                  ),
                )
              ],
            )
          ],
        ),
      ),
    ),
    backgroundColor: Colors.white, // 设置背景颜色
    isScrollControlled: true, // 是否控制滚动，默认是 false
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
      top: Radius.circular(20),
    )), // 设置圆角
  );
}

///支付密码
Future<void> paySettingsDialog() async {
  var confirm = await Get.dialog(const CustomDialog(
    title: '您还未设置支付密码，请设置支付密码',
    rightText: '设置密码',
  ));
  if (confirm == true) {
    Get.toNamed(AppRoutes.paySettingsPage);
  }
}
