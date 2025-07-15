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
                    logic.type.value == 0 ? '找回密码' : '手机号注册',
                    style: const TextStyle(
                      color: Color(0xff333333),
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  TextFormField(
                    key: logic.phoneFieldKey,
                    decoration: Public.inputDeco(hintText: '请输入手机号'),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      RegExp reg = RegExp(r'^\d{11}$');
                      if (value == null || value.isEmpty) {
                        return '手机号不能为空';
                      } else if (!reg.hasMatch(value)) {
                        return '手机号码不合法';
                      }
                      return null;
                    },
                    onChanged: (value) => logic.phone.value = value,
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    obscureText: logic.isObscure.value,
                    decoration: Public.inputDeco(hintText: '请输入密码'),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) return '密码不能为空';
                      if (value.length < 8 || value.length > 20) {
                        return '密码长度8-20位';
                      }
                      return null;
                    },
                    onChanged: (value) => logic.password.value = value,
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: '请输入验证码',
                      hintStyle: const TextStyle(
                        color: Color(0xffcccccc),
                        fontWeight: FontWeight.normal,
                      ),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffF0F1F2),
                        ),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xff2455FF),
                        ),
                      ),
                      suffixIcon: TextButton(
                        onPressed: logic.isEnabled.value ? logic.getCode : null,
                        child: Text(
                          logic.isEnabled.value
                              ? '发送验证码'
                              : '${logic.countdown.value} s',
                          style: const TextStyle(
                            color: Color(0xff2455FF),
                          ),
                        ),
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) return '验证码不能为空';
                      if (value.length != 6) return '验证码为6位字符';
                      return null; // 返回 null 表示校验通过
                    },
                    onChanged: (value) => logic.code.value = value,
                  ),
                  SizedBox(height: 16.h),
                  if (logic.type.value == 1)
                    TextFormField(
                      decoration: Public.inputDeco(hintText: '请输入邀请码'),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty) return '邀请码不能为空';
                        return null;
                      },
                      onChanged: (value) => logic.invitationCode.value = value,
                    ),
                  SizedBox(height: 32.h),
                  AuthButton(
                    text: '提交',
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
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                                fontSize: 12.w, color: const Color(0xff999999)),
                            children: [
                              const TextSpan(text: '我已阅读并同意'),
                              buildProtocolLink('《用户协议》', 'user_agreet'),
                              const TextSpan(text: '和'),
                              buildProtocolLink('《隐私协议》', 'policy'),
                            ],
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
