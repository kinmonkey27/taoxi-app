import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:boss_im/widget/toast.dart';

class LoginLogic extends GetxController {
  final loginKey = GlobalKey<FormState>();

  final phone = TextEditingController().obs;
  final password = TextEditingController().obs;

  final phoneFocus = FocusNode().obs;
  final passwordFocus = FocusNode().obs;

  var isObscure = true.obs;
  var isChecked = false.obs;
  var isRemember = false.obs;

  @override
  void onInit() {
    super.onInit();
    remember();
    isChecked.value = SpUtil.getBool('isAgreed') ?? false;

    // 自动刷新输入框状态（输入时刷新）
    phone.value.addListener(phone.refresh);
    password.value.addListener(password.refresh);
  }

  Future<void> confirm() async {
    FocusScope.of(Get.context!).unfocus();
    if (!loginKey.currentState!.validate()) return;
    if (!isChecked.value) return ToastTitle.showToast('msg.agreeTerms'.tr);

    ToastTitle.showLoadingToast('msg.loggingIn'.tr);
    try {
      final data = await login({
        "mobile": phone.value.text,
        "password": password.value.text,
      });
      print(data);
      print(data['access_token']);
      await SpUtil.putString('token', data['access_token']);
      SpUtil.putBool('loginState', true);
      if (isRemember.value) {
        SpUtil.putString('phone', phone.value.text);
      } else {
        SpUtil.remove('phone');
      }
      AppNavigator.startMain();
    } finally {
      BotToast.closeAllLoading();
    }
  }

  void remember() {
    final saved = SpUtil.getString('phone');
    if (saved?.isNotEmpty ?? false) {
      phone.value.text = saved!;
      isRemember.value = true;
    }
  }

  @override
  void onClose() {
    phone.value.dispose();
    password.value.dispose();
    phoneFocus.value.dispose();
    passwordFocus.value.dispose();
    super.onClose();
  }
}
