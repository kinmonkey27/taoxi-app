import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/home/home_logic.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_logic.dart';
import 'package:boss_im/widget/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:flutter/services.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/widget/permissions.dart';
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
    AppNavigator.startMain(); // 已登录 → 主页
    // Get.toNamed(AppRoutes.ad);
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

///退出
Future<void> logoutDialog() async {
  final user = Get.find<UserLogic>();
  await showDialog(
    title: 'btn.logout'.tr,
    content: 'logout.confirmTitle'.tr,
    onConfirm: user.logout,
  );
}

/// 注销
Future<void> logoffDialog() async {
  final logic = Get.find<LogoffLogic>();
  if (!logic.isChecked.value) return ToastTitle.showToast('msg.agreeTerms'.tr);
  await showDialog(
    title: 'deleteAccount.warningTitle'.tr,
    content: 'deleteAccount.warningMessage'.tr,
    confirmText: 'btn.confirm'.tr,
    onConfirm: () {
      Get.toNamed(AppRoutes.logoffDetailPage);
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
                  child: ConfirmButton(
                    color: const Color(0x101E242E),
                    isPadding: false,
                    text: cancelText ?? 'btn.cancel'.tr,
                    onPressed: () {
                      Get.back();
                      onCancel?.call();
                    },
                  ),
                ),
                SizedBox(width: 10.h),
                Expanded(
                  child: ConfirmButton(
                    isPadding: false,
                    text: confirmText ?? 'btn.confirm'.tr,
                    onPressed: () {
                      Get.back();
                      onConfirm();
                    },
                  ),
                ),
              ],
            ),
        ],
      ),
    ),
  );
}
