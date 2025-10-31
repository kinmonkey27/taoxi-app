import 'dart:async';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:boss_im/widget/toast.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class RegisterLogic extends GetxController {
  final registerKey = GlobalKey<FormState>();
  final phone = TextEditingController().obs;
  final password = TextEditingController().obs;
  final verificationCode = TextEditingController().obs;
  final invitationCode = TextEditingController().obs;
  var type = 0.obs;
  var isEnabled = true.obs;
  var isObscure = true.obs;
  var countdown = 60.obs;
  var isChecked = false.obs;

  Timer? _timer;
  final Debouncer debouncer = Debouncer(delay: Duration(milliseconds: 300));

  final phoneFocus = FocusNode().obs;
  final passwordFocus = FocusNode().obs;
  final verificationCodeFocus = FocusNode().obs;
  final invitationCodeFocus = FocusNode().obs;
  @override
  void onInit() {
    final args = Get.arguments;
    type.value = args['type'];
    phone.value.addListener(phone.refresh);
    password.value.addListener(password.refresh);
    verificationCode.value.addListener(verificationCode.refresh);
    invitationCode.value.addListener(invitationCode.refresh);
    super.onInit();
  }

  @override
  void onClose() {
    _timer?.cancel();
    phone.value.dispose();
    password.value.dispose();
    verificationCode.value.dispose();
    invitationCode.value.dispose();
    phoneFocus.value.dispose();
    passwordFocus.value.dispose();
    verificationCodeFocus.value.dispose();
    invitationCodeFocus.value.dispose();
    super.onClose();
  }

  Future<void> countDown() async {
    isEnabled.value = false;
    countdown.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--;
      } else {
        _timer?.cancel();
        isEnabled.value = true;
      }
    });
  }

  Future<void> getCode() async {
    try {
      if (type.value == 1) {
        await getRegisterCode({"mobile": phone.value.text});
        await countDown();
      } else {
        await getForgetCode({'mobile': phone.value.text});
        await countDown();
      }
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  Future<void> confirm() async {
    FocusScope.of(Get.context!).unfocus();
    if (!registerKey.currentState!.validate()) return;
    try {
      if (type.value == 1) {
        if (!isChecked.value) return ToastTitle.showToast('msg.agreeTerms'.tr);
        await register({
          'mobile': phone.value.text,
          'code': verificationCode.value.text,
          'password': password.value.text,
          'referrer_code': invitationCode.value.text,
        });
        ToastTitle.showToast('msg.registerSuccess'.tr);
      } else {
        await resetPassword({
          'mobile': phone.value.text,
          'code': verificationCode.value.text,
          'password': password.value.text,
        });
        ToastTitle.showToast('msg.passwordUpdated'.tr);
      }
      AppNavigator.startLogin();
    } catch (e) {
      print(e);
    }
  }
}
