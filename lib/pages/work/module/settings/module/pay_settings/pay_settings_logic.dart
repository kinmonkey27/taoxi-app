import 'dart:async';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class PaySettingsLogic extends GetxController {
  final user = Get.find<UserLogic>();
  var code = ''.obs;
  var password = ''.obs;
  var countdown = 60.obs;
  var isEnabled = true.obs;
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

  Future<void> getCode() async {
    try {
      await getPayCode({'mobile': user.userModel.value!.mobile});
      await countDown();
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  Future<void> verifyCode() async {
    try {
      await verifyPayCode({
        'mobile': user.userModel.value!.mobile,
        'mobile_code': code.value,
      });
      Get.toNamed(AppRoutes.payPasswordPage);
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  Future<void> updatePassword(String password) async {
    try {
      await updatePayPassword({
        'mobile': user.userModel.value?.mobile,
        'mobile_code': code.value,
        'password': password,
      });
      user.getInfo();
      Get.back();
      Get.back();
      ToastTitle.showToast('密码设置成功');
    } catch (e) {
      print(e);
    }
  }
}
