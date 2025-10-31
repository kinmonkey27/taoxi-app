import 'package:boss_im/api/user.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class InfoLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final TextEditingController nickName = TextEditingController();
  final avatar = ''.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    avatar.value = user.userModel.value!.avatar;
    nickName.text = user.userModel.value!.nickname;
    super.onInit();
  }

  Future<void> confirm() async {
    try {
      await updateUserInfo({"nickname": nickName.text, "avatar": avatar.value});
      await user.getInfo();
      Get.back();
    } catch (e) {
      print(e);
    }
  }
}
