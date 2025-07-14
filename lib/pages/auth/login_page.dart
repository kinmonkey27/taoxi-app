import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/home/home_logic.dart';
import 'package:boss_im/pages/work/module/settings/module/protocol/protocol_detail_page.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/access_request.dart';
import 'package:flutter/gestures.dart';
import '../../components/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:io';
import '../../api/auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:sp_util/sp_util.dart';

class EmailLoginPage extends StatefulWidget {
  const EmailLoginPage({super.key});

  @override
  State<EmailLoginPage> createState() => _EmailLoginPageState();
}

class _EmailLoginPageState extends State<EmailLoginPage> {
  final loginKey = GlobalKey<FormState>();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  var isObscure = true.obs;
  var isChecked = false.obs;
  var isLoading = false.obs;
  var isRemember = false.obs;
  Future<void> login() async {
    if (loginKey.currentState!.validate()) {
      if (!isChecked.value) return ToastTitle.showToast('请先阅读并同意隐私协议');
      if (isLoading.value) return;
      isLoading.value = true;
      try {
        final data = await loginPhone({
          "mobile": phone.text,
          "password": password.text,
          "client_type": Platform.isAndroid ? 'ANDROID' : 'IOS',
        });
        await SpUtil.putString('token', data['access_token']);
        print(phone.text);
        print(data['access_token']);
        SpUtil.putBool('loginState', true);
        AppNavigator.startMain();
        Get.put(HomeLogic());
        if (isRemember.value) {
          SpUtil.putString('phone', phone.text);
        } else {
          SpUtil.remove('phone');
        }
      } catch (e) {
        isLoading.value = false;
      }
    }
  }

  Future<void> remember() async {
    final savedPhone = SpUtil.getString('phone');
    phone.text = savedPhone ?? '';
    isRemember.value = savedPhone?.isNotEmpty ?? false;
  }

  @override
  void initState() {
    print('login');
    print(SpUtil.getBool('loginState'));
    remember();

    super.initState();
  }

  @override
  void dispose() {
    phone.dispose();
    password.dispose();
    super.dispose();
  }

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
              key: loginKey,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 36.w),
                children: [
                  SizedBox(height: 24.h),
                  Text(
                    '账号密码登录',
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 36.h),
                  TextFormField(
                    controller: phone,
                    decoration: const InputDecoration(
                      hintText: '请输入手机号/邮箱',
                      hintStyle: TextStyle(
                        color: Color(0xffcccccc),
                        fontWeight: FontWeight.normal,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffF0F1F2),
                        ), // 默认状态下的线条颜色
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xff2455FF),
                        ),
                      ),
                    ),
                    // autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '手机号不能为空';
                      }
                      return null;
                    },
                    onSaved: (text) {
                      print('$text');
                    },
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    controller: password,
                    obscureText: isObscure.value,
                    decoration: InputDecoration(
                      hintText: '请输入密码',
                      hintStyle: TextStyle(
                        color: Color(0xffcccccc),
                        fontWeight: FontWeight.normal,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffF0F1F2),
                        ), // 默认状态下的线条颜色
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xff2455FF),
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(isObscure.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: () => isObscure.value = !isObscure.value,
                      ),
                    ),
                    // autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '密码不能为空';
                      }
                      if (value.length < 8 || value.length > 20) {
                        return '密码长度8-20位';
                      }
                      return null; // 返回 null 表示校验通过
                    },
                    onSaved: (text) {
                      print('$text');
                    },
                  ),
                  SizedBox(height: 24.h),
                  GestureDetector(
                    onTap: () => isRemember.value = !isRemember.value,
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      children: [
                        Image.asset(
                          isRemember.value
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
                    onPressed: login,
                  ),
                  SizedBox(height: 12.h),
                  GestureDetector(
                    onTap: () => isChecked.value = !isChecked.value,
                    behavior: HitTestBehavior.translucent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          isChecked.value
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
                              TextSpan(
                                text: '《用户协议》',
                                style:
                                    const TextStyle(color: Color(0xff5E98FF)),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(AppRoutes.protocolDetailPage,
                                        arguments:
                                            Protocol(code: 'user_agreet'));
                                  },
                              ),
                              const TextSpan(text: '和'),
                              TextSpan(
                                text: '《隐私协议》',
                                style:
                                    const TextStyle(color: Color(0xff5E98FF)),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(AppRoutes.protocolDetailPage,
                                        arguments: Protocol(code: 'policy'));
                                  },
                              ),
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
