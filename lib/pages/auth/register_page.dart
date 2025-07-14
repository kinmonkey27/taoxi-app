import 'dart:convert';
import 'dart:io';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/pages/work/module/settings/module/protocol/protocol_detail_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/gestures.dart';
import '../../api/auth.dart';
import 'package:get/get.dart';
import '../../components/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:flutter/services.dart';
import 'dart:async';

class EmailRegisterPage extends StatefulWidget {
  const EmailRegisterPage({super.key});

  @override
  State<EmailRegisterPage> createState() => _EmailRegisterPageState();
}

class _EmailRegisterPageState extends State<EmailRegisterPage> {
  late int type;
  bool isEnabled = true;
  int countdown = 60;
  Timer? _timer;
  final TextEditingController phone = TextEditingController();
  final TextEditingController code = TextEditingController();
  final TextEditingController invitationCode = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController img = TextEditingController();

  final registerKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> phoneFieldKey =
      GlobalKey<FormFieldState<String>>();
  bool isObscure = true;
  bool isLoading = true;
  bool isChecked = false;
  var base64Image = ''.obs;
  var bytes = Uint8List(0).obs;
  var key = ''.obs;
  final Debouncer debouncer = Debouncer(delay: Duration(milliseconds: 300));

  Future<void> countDown() async {
    isEnabled = false;
    countdown = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (countdown > 0) {
          countdown--;
        } else {
          _timer?.cancel();
          isEnabled = true;
        }
      });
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
                        controller: img,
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
                            hintText: '请输入图片验证码',
                            hintStyle: TextStyle(fontSize: 12)),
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
                    text: '确认',
                    onPressed: () async {
                      if (img.text.isNotEmpty) {
                        Get.back();
                        try {
                          await sendRegisterPhoneCode({
                            "mobile": phone.text,
                            "captcha": img.text,
                            "captcha_key": key.value,
                          });
                          await countDown();
                        } catch (e) {
                          print(e);
                        }
                      } else {
                        ToastTitle.showToast('请输入图片验证码');
                      }
                    })
              ],
            ),
          ),
        ),
      );
    } catch (e) {
      print(e);
    }
  }

  Future<void> getCode() async {
    if (phoneFieldKey.currentState!.validate()) {
      try {
        if (type == 1) {
          await getImgCode();
        } else {
          await sendForgotPwdPhoneCode({'mobile': phone.text});
          await countDown();
        }
      } catch (e) {
        print('Error parsing JSON: $e');
      }
    }
  }

  Future<void> confirm() async {
    if (registerKey.currentState!.validate()) {
      try {
        if (!isChecked) {
          ToastTitle.showToast('请先阅读并同意隐私协议');
          return;
        }
        String? platformUuid = '9999';
        final platformType =
            Platform.isAndroid ? 'ANDROID' : (Platform.isIOS ? 'IOS' : '');
        if (type == 1) {
          await registerPhone({
            'mobile': phone.text,
            'code': code.text,
            'password': password.text,
            'referrer_code': invitationCode.text,
            'platform_uuid': platformUuid,
            'client_type': platformType,
          });

          ToastTitle.showToast('注册成功');
        } else {
          await forgotPhonePassword({
            'mobile': phone.text,
            'code': code.text,
            'password': password.text,
          });

          ToastTitle.showToast('密码修改成功');
        }
        Get.offNamed(AppRoutes.loginPage);
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    type = args['type'];
    code.text = ''; //初始化值
    password.text = ''; //初始化值
    img.text = ''; //初始化值
  }

  @override
  void dispose() {
    code.dispose();
    password.dispose();
    invitationCode.dispose();
    img.dispose();
    _timer?.cancel();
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
          child: Form(
            key: registerKey,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 36.w),
              children: [
                SizedBox(height: 24.h),
                Text(
                  type == 0 ? '找回密码' : '手机号注册',
                  style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 36.h),
                TextFormField(
                  key: phoneFieldKey,
                  controller: phone,
                  decoration: const InputDecoration(
                    hintText: '请输入手机号',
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
                  validator: (value) {
                    RegExp reg = RegExp(r'^\d{11}$');
                    if (value == null || value.isEmpty) {
                      return '手机号不能为空';
                    } else if (!reg.hasMatch(value)) {
                      return '手机号码不合法';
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
                  obscureText: isObscure,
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
                      icon: Icon(isObscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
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
                SizedBox(height: 16.h),
                TextFormField(
                  controller: code,
                  decoration: InputDecoration(
                    // prefixText: '验证码',
                    hintText: '请输入验证码',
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
                    suffixIcon: TextButton(
                      onPressed: isEnabled ? getCode : null,
                      child: Text(
                        isEnabled ? '发送验证码' : '$countdown s',
                        style: const TextStyle(
                          color: Color(0xff2455FF),
                        ),
                      ),
                    ),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '验证码不能为空';
                    }
                    if (value.length != 6) {
                      return '验证码为6位字符';
                    }
                    return null; // 返回 null 表示校验通过
                  },
                ),
                SizedBox(height: 16.h),
                if (type == 1)
                  TextFormField(
                    controller: invitationCode,
                    decoration: const InputDecoration(
                      hintText: '邀请码',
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
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '邀请码不能为空';
                      }
                      return null;
                    },
                  ),
                SizedBox(height: 32.h),
                AuthButton(
                  text: '提交',
                  height: 48,
                  onPressed: confirm,
                ),
                SizedBox(height: 12.h),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isChecked = !isChecked;
                    });
                  },
                  behavior: HitTestBehavior.translucent,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        isChecked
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
                              style: const TextStyle(color: Color(0xff5E98FF)),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(AppRoutes.protocolDetailPage,
                                      arguments: Protocol(code: 'user_agreet'));
                                },
                            ),
                            const TextSpan(text: '和'),
                            TextSpan(
                              text: '《隐私协议》',
                              style: const TextStyle(color: Color(0xff5E98FF)),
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
    );
  }
}
