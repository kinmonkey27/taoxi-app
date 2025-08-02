import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:boss_im/components/toast.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterLogic extends GetxController {
  final registerKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> phoneFieldKey =
      GlobalKey<FormFieldState<String>>();
  var phone = ''.obs;
  var password = ''.obs;
  var code = ''.obs;
  var invitationCode = ''.obs;
  var img = ''.obs;
  var type = 0.obs;
  var isEnabled = true.obs;
  var countdown = 60.obs;
  Timer? _timer;
  var isObscure = true.obs;
  var isLoading = true.obs;
  var isChecked = false.obs;
  var base64Image = ''.obs;
  var bytes = Uint8List(0).obs;
  var key = ''.obs;
  final Debouncer debouncer = Debouncer(delay: Duration(milliseconds: 300));

  @override
  void onInit() {
    final args = Get.arguments;
    type.value = args['type'];
    super.onInit();
  }

  @override
  void onClose() {
    _timer?.cancel();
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

  Future<void> getImg() async {
    try {
      final data = await imgCode();
      base64Image.value = data['captcha']['img'];
      String pureBase64 = base64Image.value.split(',').last;
      bytes.value = const Base64Decoder().convert(pureBase64);
      key.value = data['captcha']['key'];
    } catch (e) {
      print(e);
    }
  }

  Future<void> getImgCode() async {
    try {
      await getImg();
      try {
        await Get.dialog(
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400),
            child: AlertDialog(
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDFDFDF)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff999999)),
                            ),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 16),
                            hintText: 'pleaseEnterImageVerificationCode',
                            hintStyle: TextStyle(fontSize: 12),
                          ),
                          onChanged: (value) => img.value = value,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Obx(
                        () => GestureDetector(
                          onTap: () {
                            debouncer(() => getImg());
                          },
                          child: Image.memory(
                            bytes.value,
                            width: 100.w,
                            height: 40.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  AuthButton(
                      text: 'confirm'.tr,
                      onPressed: () async {
                        if (img.value.isNotEmpty) {
                          Get.back();
                          try {
                            await sendRegisterPhoneCode({
                              "mobile": phone.value,
                              "captcha": img.value,
                              "captcha_key": key.value,
                            });
                            await countDown();
                          } catch (e) {
                            print(e);
                          }
                        } else {
                          ToastTitle.showToast(
                              'pleaseEnterImageVerificationCode'.tr);
                        }
                      })
                ],
              ),
            ),
          ),
        );
      } catch (e, s) {
        print(s);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> getCode() async {
    if (phoneFieldKey.currentState!.validate()) {
      try {
        if (type.value == 1) {
          await getImgCode();
        } else {
          await sendForgotPwdPhoneCode({'mobile': phone.value});
          await countDown();
        }
      } catch (e) {
        print('Error parsing JSON: $e');
      }
    }
  }

  Future<void> confirm() async {
    FocusScope.of(Get.context!).unfocus();

    if (registerKey.currentState!.validate()) {
      try {
        if (!isChecked.value) {
          return ToastTitle.showToast('pleaseAgreeToTerms'.tr);
        }
        if (type.value == 1) {
          await registerPhone({
            'mobile': phone.value,
            'code': code.value,
            'password': password.value,
            'referrer_code': invitationCode.value,
            'platform_uuid': '9999',
            'client_type': Platform.isAndroid ? 'ANDROID' : 'IOS',
          });
          ToastTitle.showToast('registerSuccess'.tr);
        } else {
          await forgotPhonePassword({
            'mobile': phone.value,
            'code': code.value,
            'password': password.value,
          });
          ToastTitle.showToast('passwordUpdatedSuccessfully'.tr);
        }
        AppNavigator.startLogin();
      } catch (e) {
        print(e);
      }
    }
  }
}
