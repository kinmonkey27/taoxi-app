import 'package:boss_im/pages/auth/register/register_logic.dart';
import 'package:boss_im/utils/public.dart';
import '../../../components/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RegisterPage extends StatelessWidget {
  final logic = Get.find<RegisterLogic>();

  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: Obx(
        () => Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/work_bg.png'),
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
                        ? 'forgotPassword'.tr
                        : 'registerWithPhoneNumber'.tr,
                    style: const TextStyle(
                      color: Color(0xff333333),
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  TextFormField(
                    key: logic.phoneFieldKey,
                    decoration:
                        Public.inputDeco(hintText: 'enterPhoneNumber'.tr),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      RegExp reg = RegExp(r'^\d{11}$');
                      if (value == null || value.isEmpty) {
                        return 'mobileCannotBeEmpty'.tr;
                      } else if (!reg.hasMatch(value)) {
                        return 'phoneNumberIsInvalid'.tr;
                      }
                      return null;
                    },
                    onChanged: (value) => logic.phone.value = value,
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    obscureText: logic.isObscure.value,
                    decoration: Public.inputDeco(
                      hintText: 'enterPassword'.tr,
                      suffixIcon: IconButton(
                        icon: Icon(logic.isObscure.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: () {
                          logic.isObscure.value = !logic.isObscure.value;
                        },
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'passwordCannotBeEmpty'.tr;
                      }
                      if (value.length < 8 || value.length > 20) {
                        return 'passwordLengthInvalid'.tr;
                      }
                      return null;
                    },
                    onChanged: (value) => logic.password.value = value,
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    decoration: Public.inputDeco(
                      hintText: 'enterVerificationCode'.tr,
                      suffixIcon: TextButton(
                        onPressed: logic.isEnabled.value ? logic.getCode : null,
                        child: Text(
                          logic.isEnabled.value
                              ? 'getVerificationCode'.tr
                              : '${logic.countdown.value} s',
                          style: const TextStyle(
                            color: Color(0xff2455FF),
                          ),
                        ),
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'verificationCodeCannotBeEmpty'.tr;
                      }
                      if (value.length != 6) {
                        return 'verificationCodeInvalidLength'.tr;
                      }
                      return null; // 返回 null 表示校验通过
                    },
                    onChanged: (value) => logic.code.value = value,
                  ),
                  SizedBox(height: 16.h),
                  if (logic.type.value == 1)
                    TextFormField(
                      decoration:
                          Public.inputDeco(hintText: 'enterInvitationCode'.tr),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'inviteCodeCannotBeEmpty'.tr;
                        }
                        return null;
                      },
                      onChanged: (value) => logic.invitationCode.value = value,
                    ),
                  SizedBox(height: 32.h),
                  AuthButton(
                    text: 'submit'.tr,
                    height: 48,
                    onPressed: logic.confirm,
                  ),
                  SizedBox(height: 12.h),
                  GestureDetector(
                    onTap: () => logic.isChecked.value = !logic.isChecked.value,
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          logic.isChecked.value
                              ? 'assets/images/icons/check_true.png'
                              : 'assets/images/icons/check_false.png',
                          width: 16.w,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 12.w,
                                color: const Color(0xff999999),
                              ),
                              children: [
                                TextSpan(text: 'iHaveReadAndAgree'.tr),
                                buildProtocolLink(
                                    'userAgreement'.tr, 'user_agreet'),
                                TextSpan(text: 'and'.tr),
                                buildProtocolLink('privacyPolicy'.tr, 'policy'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
