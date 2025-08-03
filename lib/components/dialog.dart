import 'package:boss_im/pages/home/home_logic.dart';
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
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

///商家申请
Future<void> businessDialog() async {
  await Get.dialog(
    AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/business_CREATED.png',
            width: 64.w,
          ),
          SizedBox(height: 16.h),
          Text(
            '待平台审核',
            style: TextStyle(
              color: Color(0xff1E242E),
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            '您的入驻申请已提交，待平台审核，审核通过后将在平台展示，审核不通过系统将自动退还您的BTB',
            style: TextStyle(
              color: Color(0xff333333),
              fontSize: 15.w,
            ),
          ),
          SizedBox(height: 23.h),
          AuthButton(
            text: '查看申请',
            onPressed: () {
              Get.back();
              Get.toNamed(AppRoutes.businessMinePage);
            },
          )
        ],
      ),
    ),
  );
}

///消费金购买
Future<void> consumeDialog(btb, consume) async {
  await Get.dialog(
    AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/business_CREATED.png',
            width: 64.w,
          ),
          SizedBox(height: 16.h),
          Text(
            '兑换成功',
            style: TextStyle(
              color: Color(0xff1E242E),
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            '${btb}BTB已兑换为$consume 个消费金，请尽快消费～',
            style: TextStyle(
              color: Color(0xff333333),
              fontSize: 15.w,
            ),
          ),
          SizedBox(height: 23.h),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: Color(0x101E242E),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      '继续兑换',
                      style: TextStyle(
                        fontSize: 14.w,
                        color: Color(0xff1E242E),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: AuthButton(
                  height: 40.h,
                  fontSize: 14.w,
                  borderRadius: 6.r,
                  text: '去消费',
                  onPressed: () {
                    Get.until((route) => route.settings.name == AppRoutes.home);
                    Get.find<HomeLogic>().switchTab(1);
                  },
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    Key? key,
    this.title,
    this.url,
    this.content,
    this.rightText,
    this.leftText,
    this.onTapLeft,
    this.onTapRight,
  }) : super(key: key);
  final String? title;
  final String? url;
  final String? content;
  final String? rightText;
  final String? leftText;
  final Function()? onTapLeft;
  final Function()? onTapRight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Container(
            width: 280.w,
            color: const Color(0xFFFFFFFF),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Text(title ?? '',
                      style:
                          TextStyle(fontSize: 14.w, color: Color(0xff333333))),
                ),
                Divider(
                  color: const Color(0xFFE8EAEF),
                  height: 0.5.h,
                ),
                Row(
                  children: [
                    _button(
                      bgColor: const Color(0xFFFFFFFF),
                      text: leftText ?? 'cancel'.tr,
                      textStyle: TextStyle(
                        color: Color(0xFF0C1C33),
                        fontSize: 17.sp,
                      ),
                      onTap: () {
                        Get.back(result: false);
                        if (onTapLeft != null) onTapLeft!(); // 可选回调
                      },
                    ),
                    Container(
                      color: const Color(0xFFE8EAEF),
                      width: 0.5.w,
                      height: 48.h,
                    ),
                    _button(
                      bgColor: const Color(0xFFFFFFFF),
                      text: rightText ?? 'confirm'.tr,
                      textStyle: TextStyle(
                        color: const Color(0xFF1576FF),
                        fontSize: 17.sp,
                      ),
                      onTap: () {
                        Get.back(result: true);
                        if (onTapRight != null) onTapRight!(); // 可选回调
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _button({
    required Color bgColor,
    required String text,
    required TextStyle textStyle,
    Function()? onTap,
  }) =>
      Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(6),
              color: bgColor,
            ),
            height: 48.h,
            alignment: Alignment.center,
            child: Text(
              text,
              style: textStyle,
            ),
          ),
        ),
      );
}
