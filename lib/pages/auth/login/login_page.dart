import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/button.dart';
import 'login_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';

class LoginPage extends StatelessWidget {
  final logic = Get.find<LoginLogic>();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/page_bg.png'),
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Obx(
            () => Form(
              key: logic.loginKey,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 36.w),
                children: [
                  SizedBox(height: 24.h),
                  Text(
                    'title.login'.tr,
                    style: TextStyle(
                      color: const Color(0xff333333),
                      fontSize: 30.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  phoneInput(),
                  SizedBox(height: 16.h),
                  passwordInput(),
                  SizedBox(height: 16.h),
                  rememberAccount(),
                  SizedBox(height: 32.h),
                  ConfirmButton(
                    text: 'btn.login'.tr,
                    onPressed: logic.confirm,
                    isPadding: false,
                    isEnabled: logic.phone.value.text.isNotEmpty &&
                        logic.password.value.text.isNotEmpty,
                  ),
                  SizedBox(height: 12.h),
                  register(),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 36.w),
        child: bottomNavigation(),
      ),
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

  Widget rememberAccount() {
    return GestureDetector(
      onTap: () => logic.isRemember.value = !logic.isRemember.value,
      child: Row(
        children: [
          Image.asset(
            logic.isRemember.value
                ? 'assets/images/icons/check_true.png'
                : 'assets/images/icons/check_false.png',
            width: 14.w,
          ),
          SizedBox(width: 8.w),
          Text(
            'label.rememberAccount'.tr,
            style: TextStyle(
              fontSize: 12.w,
              color: const Color(0xff1E242E),
            ),
          ),
        ],
      ),
    );
  }

  Widget register() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        textLink('btn.registerNow'.tr, () {
          Get.toNamed(AppRoutes.registerPage, arguments: {'type': 1});
        }),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 24.w),
          width: 0.5.w,
          height: 14.h,
          color: const Color(0xff7C7C7C),
        ),
        textLink('btn.forgotPassword'.tr, () {
          Get.toNamed(AppRoutes.registerPage, arguments: {'type': 0});
        }),
      ],
    );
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

  Widget textLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(color: const Color(0xff7C7C7C), fontSize: 13.w),
      ),
    );
  }
}
