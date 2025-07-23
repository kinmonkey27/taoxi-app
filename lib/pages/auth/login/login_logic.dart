import 'package:boss_im/routes/app_navigator.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/pages/home/home_logic.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import '../../../../api/auth.dart';

class LoginLogic extends GetxController {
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
        // 跳转到主页
        AppNavigator.startMain();
        Get.put(HomeLogic());
        // 保存或清除手机号
        if (isRemember.value) {
          SpUtil.putString('phone', phone.value);
        } else {
          SpUtil.remove('phone');
        }
      } catch (e) {
        BotToast.showText(text: "登录失败: $e");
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

  void logout() {
    SpUtil.putBool('loginState', false);
    print('out');
    print(SpUtil.getBool('loginState'));
    SpUtil.remove('token');
    AppNavigator.startLogin();
  }
}
