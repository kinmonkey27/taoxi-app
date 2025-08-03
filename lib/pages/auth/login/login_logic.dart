import 'package:boss_im/api/auth.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/components/toast.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class LoginLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final logic = Get.find<DownloadLogic>();
  final loginKey = GlobalKey<FormState>();
  var phone = ''.obs;
  var password = ''.obs;
  var isObscure = true.obs;
  var isChecked = false.obs;
  var isLoading = false.obs;
  var isRemember = false.obs;

  @override
  void onInit() {
    remember();
    check();
    super.onInit();
  }

  Future<void> login() async {
    FocusScope.of(Get.context!).unfocus();
    if (loginKey.currentState!.validate()) {
      if (!isChecked.value) {
        return ToastTitle.showToast('pleaseAgreeToTerms'.tr);
      }
      ToastTitle.showLoadingToast('登录中');
      try {
        final data = await loginPhone({
          "mobile": phone.value,
          "password": password.value,
          "client_type": Platform.isAndroid ? 'ANDROID' : 'IOS',
        });
        await SpUtil.putString('token', data['access_token']);
        SpUtil.putBool('loginState', true);
        user.getInfo();
        user.getGrade();
        logic.getVersion();
        AppNavigator.startMain();
        if (isRemember.value) {
          SpUtil.putString('phone', phone.value);
        } else {
          SpUtil.remove('phone');
        }
      } catch (e) {
        print(e);
      } finally {
        BotToast.closeAllLoading();
      }
    }
  }

  Future<void> remember() async {
    final savedPhone = SpUtil.getString('phone');
    phone.value = savedPhone ?? '';
    isRemember.value = savedPhone?.isNotEmpty ?? false;
  }

  Future<void> check() async {
    isChecked.value = SpUtil.getBool('isAgreed') ?? false;
  }
}
