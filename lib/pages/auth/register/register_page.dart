import 'package:boss_im/pages/auth/register/register_logic.dart';
import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/utils/public.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';

class RegisterPage extends StatelessWidget {
  final logic = Get.find<RegisterLogic>();

  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(onPressed: Get.back, icon: Icon(Icons.close)),
      ),
      body: Obx(
        () => Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/page_bg.png'),
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
            child: Form(
              key: logic.registerKey,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 36.w),
                children: [
                  SizedBox(height: 24.h),
                  Text(
                    logic.type.value == 0
                        ? 'title.recoverPassword'.tr
                        : 'title.register'.tr,
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 30.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  phoneInput(),
                  SizedBox(height: 16.h),
                  passwordInput(),
                  SizedBox(height: 16.h),
                  verificationCodeInput(),
                  SizedBox(height: 16.h),
                  if (logic.type.value == 1) invitationCodeInput(),
                  SizedBox(height: 32.h),
                  ConfirmButton(
                    text: logic.type.value == 1
                        ? 'btn.register'.tr
                        : 'btn.confirm'.tr,
                    onPressed: logic.confirm,
                    isPadding: false,
                    isEnabled: logic.phone.value.text.isNotEmpty &&
                        logic.password.value.text.isNotEmpty &&
                        logic.verificationCode.value.text.isNotEmpty,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: logic.type.value == 1
          ? Container(
              padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 36.w),
              child: bottomNavigation(),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget phoneInput() {
    return Obx(
      () {
        final hasText = logic.phone.value.text.isNotEmpty;
        final focused = logic.phoneFocus.value.hasFocus;
        return TextFormField(
          controller: logic.phone.value,
          focusNode: logic.phoneFocus.value,
          decoration: Public.inputDeco(
            prefixIcon: Container(
              padding: EdgeInsets.only(left: 10.w),
              alignment: Alignment.centerLeft,
              width: 80.w,
              child: Text('phone'.tr, style: TextStyle(fontSize: 15.w)),
            ),
            hintText: hint('phone'),
            suffixIcon: hasText && focused
                ? GestureDetector(
                    onTap: () => logic.phone.value.clear(),
                    child: Icon(
                      Icons.cancel,
                      size: 18.w,
                      color: Color(0xffd8d8d8),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            RegExp reg = RegExp(r'^\d{11}$');
            if (value == null || value.isEmpty) {
              return hint('phone');
            } else if (!reg.hasMatch(value)) {
              return 'error.invalidPhone'.tr;
            }
            return null;
          },
        );
      },
    );
  }

  Widget passwordInput() {
    final hasText = logic.password.value.text.isNotEmpty;
    final focused = logic.passwordFocus.value.hasFocus;
    return Obx(
      () {
        return TextFormField(
          controller: logic.password.value,
          focusNode: logic.passwordFocus.value,
          obscureText: logic.isObscure.value,
          decoration: Public.inputDeco(
            prefixIcon: Container(
              padding: EdgeInsets.only(left: 10.w),
              alignment: Alignment.centerLeft,
              width: 80.w,
              child: Text('password'.tr, style: TextStyle(fontSize: 15.w)),
            ),
            hintText: hint('password'),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasText && focused)
                  GestureDetector(
                    onTap: () => logic.password.value.clear(),
                    child: Icon(
                      Icons.cancel,
                      size: 18.w,
                      color: Color(0xffd8d8d8),
                    ),
                  ),
                IconButton(
                  icon: Icon(
                    logic.isObscure.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18.w,
                    color: Color(0xff999999),
                  ),
                  onPressed: () =>
                      logic.isObscure.value = !logic.isObscure.value,
                ),
              ],
            ),
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return error('password');
            }
            if (value.length < 8 || value.length > 20) {
              return 'error.passwordLength'.tr;
            }
            return null;
          },
        );
      },
    );
  }

  Widget verificationCodeInput() {
    return Obx(
      () {
        return TextFormField(
          controller: logic.verificationCode.value,
          decoration: Public.inputDeco(
            prefixIcon: Container(
              padding: EdgeInsets.only(left: 10.w),
              alignment: Alignment.centerLeft,
              width: 80.w,
              child:
                  Text('verificationCode'.tr, style: TextStyle(fontSize: 15.w)),
            ),
            hintText: hint('verificationCode'),
            suffixIcon: Container(
              margin: EdgeInsets.only(right: 10.w),
              alignment: Alignment.centerRight,
              width: 80.w,
              child: GestureDetector(
                onTap: logic.isEnabled.value ? logic.getCode : null,
                child: Text(
                  logic.isEnabled.value
                      ? 'btn.getCode'.tr
                      : '${logic.countdown.value} s',
                  style: TextStyle(color: Color(0xff4C4C4C), fontSize: 15.w),
                ),
              ),
            ),
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return error('verificationCode');
            }
            if (value.length != 6) {
              return 'error.invalidCodeLength'.tr;
            }
            return null; // 返回 null 表示校验通过
          },
        );
      },
    );
  }

  Widget invitationCodeInput() {
    return Obx(() {
      final hasText = logic.invitationCode.value.text.isNotEmpty;
      final focused = logic.invitationCodeFocus.value.hasFocus;
      return TextFormField(
        controller: logic.invitationCode.value,
        focusNode: logic.invitationCodeFocus.value,
        decoration: Public.inputDeco(
          prefixIcon: Container(
            padding: EdgeInsets.only(left: 10.w),
            alignment: Alignment.centerLeft,
            width: 80.w,
            child: Text('inviteCode'.tr, style: TextStyle(fontSize: 15.w)),
          ),
          hintText: hint('inviteCode'),
          suffixIcon: hasText && focused
              ? GestureDetector(
                  onTap: () => logic.invitationCode.value.clear(),
                  child: Icon(
                    Icons.cancel,
                    size: 18.w,
                    color: Color(0xffd8d8d8),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      );
    });
  }

  Widget bottomNavigation() {
    return Obx(
      () => GestureDetector(
        onTap: () {
          logic.isChecked.value = !logic.isChecked.value;
          SpUtil.putBool('isAgreed', logic.isChecked.value);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              logic.isChecked.value
                  ? 'assets/images/icons/check_true.png'
                  : 'assets/images/icons/check_false.png',
              width: 14.w,
            ),
            SizedBox(width: 4.w),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12.w,
                  color: const Color(0xff999999),
                ),
                children: [
                  TextSpan(text: 'agree.readAndAccept'.tr),
                  buildProtocolLink('agreement.user'.tr, 'user_agreet'),
                  TextSpan(text: 'and'.tr),
                  buildProtocolLink('agreement.privacy'.tr, 'policy'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
