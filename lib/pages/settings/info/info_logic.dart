import 'dart:io';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/api/settings.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class InfoLogic extends GetxController {
  final user = Get.find<UserLogic>();

  final formKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> phoneKey =
      GlobalKey<FormFieldState<String>>();
  var isChecked = false.obs;
  var name = ''.obs;
  var idCard = ''.obs;
  var nickName = ''.obs;
  var isLoading = false.obs;
  final ImagePicker picker = ImagePicker();

  @override
  void onInit() {
    nickName.value = user.userModel.value?.nickname ?? '';
    getInfo();
    super.onInit();
  }

  Future<void> updateAuth() async {
    if (!isChecked.value) {
      ToastTitle.showToast('pleaseAgreeToTerms'.tr);
      return;
    }
    if (formKey.currentState!.validate()) {
      try {
        await realNameAuth({
          "c_type": 'IDCARD',
          "real_name": name.value,
          "id_no": idCard.value,
        });
        ToastTitle.showToast('认证成功');
        Get.back();
      } catch (e) {
        print(e);
      }
    }
  }

  Future<void> getInfo() async {
    try {
      if (user.userModel.value?.idAuthStatus == 1) {
        final data = await getAuthInfo();
        name.value = data['real_name'];
        idCard.value = data['id_number'];
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        File imageFile = File(pickedFile.path);
        int fileSize = await imageFile.length();
        isLoading.value = true;
        if (fileSize > 5 * 1024 * 1024) {
          var compressedFile = await testCompressAndGetFile(imageFile,
              '${imageFile.path.replaceAll('.jpg', '')}_compressed.jpg');
          await updateImg(compressedFile); // 使用压缩后的文件上传
          Get.back();
          isLoading.value = false;
        } else {
          await updateAvatar(imageFile);
          Get.back();
        }
      }
    } catch (e) {
      isLoading.value = false;
      print(e);
    }
  }

// 假设返回的是XFile的情况下的处理方式
  Future<File> testCompressAndGetFile(File file, String targetPath) async {
    var xResult = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 60, // 根据需要调整质量
    );
    if (xResult == null) throw Exception("compressionFailed".tr);
    // 转换XFile到File
    File resultFile = File(xResult.path);
    return resultFile;
  }

  Future<void> updateInfo() async {
    try {
      await updateNickname({"nickname": nickName.value});
      Get.back();
    } catch (e) {
      print(e);
    }
  }
}
