import 'login_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import '../../../components/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:sp_util/sp_util.dart';

class LoginPage extends StatelessWidget {
  final logic = Get.find<LoginLogic>();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/work_bg.png'),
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
                  const Text(
                    '账号密码登录',
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  TextFormField(
                    decoration: Public.inputDeco(hintText: '请输入手机号/邮箱'),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '手机号不能为空';
                      }
                      return null;
                    },
                    onChanged: (value) => logic.phone.value = value,
                    initialValue: logic.phone.value,
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    obscureText: logic.isObscure.value,
                    decoration: Public.inputDeco(
                      hintText: '请输入密码',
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
                        return '密码不能为空';
                      }
                      if (value.length < 8 || value.length > 20) {
                        return '密码长度8-20位';
                      }
                      return null;
                    },
                    onChanged: (value) => logic.password.value = value,
                  ),
                  SizedBox(height: 24.h),
                  GestureDetector(
                    onTap: () =>
                        logic.isRemember.value = !logic.isRemember.value,
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      children: [
                        Image.asset(
                          logic.isRemember.value
                              ? 'assets/images/icons/check_true.png'
                              : 'assets/images/icons/check_false.png',
                          width: 16.w,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '记住账户',
                          style: TextStyle(
                              fontSize: 14.w, color: Color(0xff666666)),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                  AuthButton(
                    text: '登录',
                    height: 50,
                    onPressed: logic.login,
                  ),
                  SizedBox(height: 12.h),
                  GestureDetector(
                    onTap: () {
                      logic.isChecked.value = !logic.isChecked.value;
                      SpUtil.putBool(
                          'isAgreed', logic.isChecked.value); // 同步保存状态
                    },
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
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.registerPage, arguments: {'type': 1});
                },
                child: Text(
                  '立即注册',
                  style: TextStyle(color: Color(0xff2455FF), fontSize: 12.w),
                )),
            Container(width: .5, height: 16.h, color: Color(0xff999999)),
            TextButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.registerPage, arguments: {'type': 0});
                },
                child: Text(
                  '忘记密码',
                  style: TextStyle(color: Color(0xff2455FF), fontSize: 12.w),
                )),
          ],
        ),
      ),
    );
  }
}
