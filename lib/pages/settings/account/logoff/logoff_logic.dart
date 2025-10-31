import 'dart:async';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/widget/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LogoffLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final formKey = GlobalKey<FormState>();
  var code = ''.obs;
  var countdown = 60.obs;
  var isEnabled = true.obs;
  var isChecked = false.obs;

  Timer? _timer;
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

  void getCode() async {
    try {
      await getDeleteCode({'mobile': user.userModel.value!.mobile});
      await countDown();
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  Future<void> confirm() async {
    if (formKey.currentState!.validate()) {
      try {
        await deleteAccount(
            {'mobile': user.userModel.value!.mobile, 'sms_code': code.value});
        ToastTitle.showToast('注销申请提交成功，7天后账号将自动注销，期间将无法登录');
        user.logout();
      } catch (e) {
        print(e);
      }
    }
  }
}
