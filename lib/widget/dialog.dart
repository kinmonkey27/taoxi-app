import 'package:boss_im/getX/download_logic.dart';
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
import 'package:url_launcher/url_launcher.dart';

Future<void> checkNavigate() async {
  showAgreeDialog();
  final hasAgreed = SpUtil.getBool('agree', defValue: false);
  if (Platform.isAndroid) {
    if (hasAgreed == true) {
      loginState();
    } else {
      showAgreeDialog();
    }
  } else {
    loginState();
  }
}

void loginState() {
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
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Container(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('欢迎使用淘喜', style: TextStyle(fontSize: 20.w)),
            SizedBox(height: 12.h),
            RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.grey, fontSize: 14.w),
                children: [
                  const TextSpan(text: '我们非常重视对个人信息的保护，请仔细阅读'),
                  buildProtocolLink('《用户协议》', 'user_agreet'),
                  const TextSpan(text: '和'),
                  buildProtocolLink('《隐私协议》', 'policy'),
                  const TextSpan(
                    text: '全部条款。\n\n为了您更好的体验功能，需要您提供必要授权。点击“同意”视为您已同意上述协议的全部内容。'
                        '\n\n如您不同意提供必要授权，很遗憾，您将无法使用淘喜。\n\n',
                  ),
                ],
              ),
            ),
            ConfirmButton(
              isPadding: false,
              text: '同意',
              onPressed: () async {
                SpUtil.putBool('agree', true);
                Get.back();
                bool granted = await Permissions.notification();
                AppNavigator.startLogin();
              },
            ),
            TextButton(
              onPressed: () => SystemNavigator.pop(),
              child: Text(
                '不同意',
                style: TextStyle(color: Color(0xff333333), fontSize: 14.w),
              ),
            ),
          ],
        ),
      ),
    ),
    barrierDismissible: false,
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

/// 版本更新
Future<void> versionDialog() async {
  final logic = Get.find<DownloadLogic>();
  await logic.getPackageInfo();
  if (logic.versionNow.value != logic.versionModel.value!.version) {
    Get.dialog(
      Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Obx(
              () => Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/version_bg.png'),
                  ),
                ),
                width: 280.w,
                height: 275.h,
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        children: [
                          SizedBox(height: 18.h),
                          Text(
                            '发现新版本',
                            style: TextStyle(
                              fontSize: 21.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'V${logic.versionModel.value!.version}',
                            style: TextStyle(
                                color: Color(0xff999999), fontSize: 13.w),
                          ),
                          SizedBox(height: 15.h),
                          Text(
                            '更新内容：',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            logic.versionModel.value?.content ?? '',
                            style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 12.w,
                              height: 1.5.h,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    if (logic.isDownloading.value)
                      Column(
                        children: [
                          Container(
                            width: 248.w,
                            height: 2.h,
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(1.r),
                            ),
                            child: Stack(
                              children: [
                                Container(
                                  width: 248.w * logic.downloadProgress.value,
                                  height: 2.h,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFFCD01),
                                    borderRadius: BorderRadius.circular(1.r),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            logic.downloadProgress.value < 1
                                ? '请勿退出，正在下载 ${(logic.downloadProgress.value * 100).toStringAsFixed(0)}%'
                                : '下载完成 100%',
                            style: TextStyle(
                                color: Color(0xff333333), fontSize: 12),
                          ),
                        ],
                      ),
                    if (!logic.isDownloading.value)
                      Column(
                        children: [
                          Row(
                            children: [
                              if (logic.versionModel.value!.isForce == 0)
                                Expanded(
                                  child: ConfirmButton(
                                    isPadding: false,
                                    padding: 10.h,
                                    fontSize: 14.w,
                                    color: Colors.grey[200],
                                    text: '取消',
                                    onPressed: () => Get.back(),
                                  ),
                                ),
                              if (logic.versionModel.value!.isForce == 0)
                                SizedBox(width: 16.w),
                              Expanded(
                                child: ConfirmButton(
                                  isPadding: false,
                                  padding: 10.h,
                                  fontSize: 14.w,
                                  text: '立即更新',
                                  onPressed: () async {
                                    if (Platform.isAndroid) {
                                      await logic.startDownload(
                                          logic.versionModel.value!.url);
                                    } else if (Platform.isIOS) {
                                      await launchUrl(Uri.parse(
                                          'https://itunes.apple.com/us/app/apple-store/id6739243009'));
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -26.h,
              right: 16.w,
              child: Image.asset(
                'assets/images/version_update.png',
                width: 104.w,
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  } else {
    print('已是最新版本');
  }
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
