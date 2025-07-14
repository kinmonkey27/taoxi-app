import 'dart:io';
import 'package:boss_im/pages/work/module/settings/module/protocol/protocol_detail_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:flutter/services.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/components/permissions.dart';
import 'package:get/get.dart';

class AgreementDialog {
  static void checkNavigate() async {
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

  static void _navigateBasedOnLoginState() {
    var loginState = SpUtil.getBool('loginState');
    if (loginState == true) {
      AppNavigator.startMain(); // 已登录 → 主页
    } else {
      AppNavigator.startLogin(); // 未登录 → 登录页
    }
  }

  static void showAgreeDialog() {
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

  static TextSpan buildProtocolLink(String text, String code) {
    return TextSpan(
      text: text,
      style: const TextStyle(color: Color(0xff2455FF)),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          Get.toNamed(AppRoutes.productsDetailPage,
              arguments: Protocol(code: code));
        },
    );
  }
}
