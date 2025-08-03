import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/home/home_logic.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_logic.dart';
import 'package:boss_im/pages/work/rights/points_consume/points_consume_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:flutter/services.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/components/permissions.dart';
import 'dart:async';

Future<void> checkNavigate() async {
  final hasAgreed = SpUtil.getBool('agree', defValue: false);
  if (Platform.isAndroid) {
    if (hasAgreed == true) {
      _navigateBasedOnLoginState();
    } else {
      showAgreeDialog();
    }
  } else {
    _navigateBasedOnLoginState();
  }
}

void _navigateBasedOnLoginState() {
  var loginState = SpUtil.getBool('loginState');
  if (loginState == true) {
    // AppNavigator.startMain(); // 已登录 → 主页
    Get.toNamed(AppRoutes.ad);
  } else {
    AppNavigator.startLogin(); // 未登录 → 登录页
  }
}

void showAgreeDialog() {
  Get.dialog(
    AlertDialog(
      title: const Center(child: Text('欢迎使用BOSS喜信')),
      content: RichText(
        text: TextSpan(
          style: const TextStyle(
              color: Color(0xff7F828A), fontSize: 16, height: 1.5),
          children: [
            const TextSpan(text: '我们非常重视对个人信息的保护，请仔细阅读'),
            buildProtocolLink('《用户协议》', 'user_agreet'),
            const TextSpan(text: '和'),
            buildProtocolLink('《隐私协议》', 'policy'),
            const TextSpan(
                text:
                    '全部条款。\n\n为了您更好的体验功能，需要您提供必要授权。点击“同意”视为您已同意上述协议的全部内容。\n\n如您不同意提供必要授权，很遗憾，您将无法使用BOSS。'),
          ],
        ),
      ),
      actions: <Widget>[
        FilledButton(
          onPressed: () async {
            Get.back();
            SpUtil.putBool('agree', true);
            bool granted = await Permissions.notification();
            if (granted) {
              AppNavigator.startLogin();
            } else {
              AppNavigator.startLogin();
            }
          },
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xff2455FF),
            minimumSize: Size(double.infinity, 40),
          ),
          child: const Text('同意', style: TextStyle(fontSize: 16)),
        ),
        Center(
          child: TextButton(
            onPressed: () => SystemNavigator.pop(),
            child: const Text('不同意',
                style: TextStyle(color: Color(0xff333333), fontSize: 16)),
          ),
        ),
      ],
    ),
  );
}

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
              'toEnsureAccountSecurity'.tr,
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
                        child: Text(
                          'cancel'.tr,
                          style: TextStyle(fontSize: 16.w),
                        ),
                      )),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: AuthButton(
                    text: 'verifyNow'.tr,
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

/// 支付密码未设置
Future<void> paySettingsDialog() async {
  await showDialog(
    title: '提示',
    content: '您还未设置支付密码，请设置支付密码',
    confirmText: '设置密码',
    onConfirm: () => Get.toNamed(AppRoutes.paySettingsPage),
  );
}

///商家申请
Future<void> businessDialog() async {
  await showDialog(
    icon: Image.asset('assets/images/business_CREATED.png', width: 64.w),
    title: '待平台审核',
    content: '您的入驻申请已提交，待平台审核，审核通过后将在平台展示，审核不通过系统将自动退还您的BTB',
    confirmText: '查看申请',
    confirmButton: true,
    onConfirm: () => Get.toNamed(AppRoutes.businessMinePage),
  );
}

///消费金购买
Future<void> consumeDialog() async {
  final logic = Get.find<PointsConsumeLogic>();
  await showDialog(
    icon: Image.asset('assets/images/business_CREATED.png', width: 64.w),
    title: '兑换成功',
    content:
        '${logic.amount.value.text}BTB已兑换为${logic.consume.value} 个消费金，请尽快消费～',
    cancelText: '继续兑换',
    confirmText: '去消费',
    onConfirm: () {
      Get.until((route) => route.settings.name == AppRoutes.home);
      Get.find<HomeLogic>().switchTab(1);
    },
  );
}

///退出
Future<void> logoutDialog() async {
  final user = Get.find<UserLogic>();
  await showDialog(
    title: '退出提醒',
    content: 'exit'.tr,
    confirmText: 'logout'.tr,
    onConfirm: () {
      user.logout();
    },
  );
}

/// 注销
Future<void> logoffDialog() async {
  final user = Get.find<UserLogic>();
  final logic = Get.find<LogoffLogic>();
  await showDialog(
    title: 'confirmDeactivation'.tr,
    content: 'deactivationConfirmation'.tr,
    confirmText: 'confirm'.tr,
    onConfirm: () {
      if (user.userModel.value!.idAuthStatus == 1) {
        Get.back();
        Get.toNamed(AppRoutes.logoffDetailPage);
      } else {
        logic.update();
      }
    },
  );
}

/// 通用对话框方法
Future<void> showDialog({
  Widget? icon,
  String? title,
  String? content,
  String? cancelText,
  String? confirmText,
  bool? confirmButton = false,
  VoidCallback? onCancel,
  required VoidCallback onConfirm,
}) async {
  await Get.dialog(
    AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            icon,
            SizedBox(height: 16.h),
          ],
          if (title != null)
            Text(
              title,
              style: TextStyle(
                color: const Color(0xff1E242E),
                fontSize: 18.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (title != null && content != null) SizedBox(height: 10.h),
          if (content != null)
            Text(
              content,
              style: TextStyle(
                color: const Color(0xff333333),
                fontSize: 15.w,
              ),
              textAlign: TextAlign.center,
            ),
          SizedBox(height: 23.h),
          if (confirmButton == false)
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Get.back();
                      onCancel?.call();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: const Color(0x101E242E),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        cancelText ?? 'cancel'.tr,
                        style: TextStyle(
                          fontSize: 14.w,
                          color: const Color(0xff1E242E),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.h),
                Expanded(
                  child: AuthButton(
                    height: 40.h,
                    fontSize: 14.w,
                    borderRadius: 6.r,
                    text: confirmText ?? 'confirm'.tr,
                    onPressed: () {
                      Get.back();
                      onConfirm();
                    },
                  ),
                ),
              ],
            ),
          if (confirmButton == true)
            AuthButton(
              text: confirmText ?? 'confirm'.tr,
              onPressed: () {
                Get.back();
                onConfirm();
              },
            )
        ],
      ),
    ),
  );
}
