import 'dart:async';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:get/get.dart';
import 'package:boss_im/api/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoffDetailPage extends StatefulWidget {
  const LogoffDetailPage({super.key});

  @override
  State<LogoffDetailPage> createState() => _LogoffDetailState();
}

class _LogoffDetailState extends State<LogoffDetailPage> {
  final user = Get.find<UserLogic>();

  final formKey = GlobalKey<FormState>();
  final TextEditingController code = TextEditingController();
  bool isEnabled = true;
  int countdown = 60;
  Timer? _timer;

  void getCode() async {
    if (!isEnabled) return;

    setState(() {
      isEnabled = false;
      countdown = 60;
    });
    try {
      await loginOutCode({'mobile': user.userModel.value!.mobile});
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
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  update() async {
    if (formKey.currentState!.validate()) {
      try {
        await loginOut(
            {'mobile': user.userModel.value!.mobile, 'sms_code': code.text});
        Get.offAllNamed('/');
        ToastTitle.showToast('注销申请提交成功，7天后账号将自动注销，期间将无法登录');
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  void dispose() {
    code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('注销身份验证'),
      ),
      body: Column(
        children: [
          Image.asset(
            'assets/images/icons/logoff_detail.png',
            width: 84.w,
          ),
          SizedBox(height: 8.h),
          const Text(
            '为了您的账号安全，请进行手机号验证',
            style: TextStyle(fontSize: 14, color: Color(0xff333333)),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          Form(
            key: formKey,
            child: Column(
              children: [
                ListTile(
                  tileColor: const Color(0xffffffff),
                  leading: Container(
                    decoration: BoxDecoration(
                      border: Border(right: BorderSide(width: .1)),
                    ),
                    width: 40,
                    child: const Text(
                      '+86',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.normal),
                    ),
                  ),
                  title: Text(
                    user.userModel.value!.mobile.replaceRange(3, 7, '****'),
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  onTap: () {},
                ),
                const DividerLine(),
                TextFormField(
                  controller: code,
                  decoration: InputDecoration(
                    hintText: '请输入验证码',
                    hintStyle: const TextStyle(
                      color: Color(0xffcccccc),
                      fontWeight: FontWeight.normal,
                    ),
                    contentPadding: EdgeInsets.all(16),
                    filled: true,
                    fillColor: const Color(0xffffffff),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(16),
                      ),
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        if (isEnabled) getCode();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(left: BorderSide(width: .1)),
                        ),
                        margin: EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        width: 100,
                        child: Text(
                          isEnabled ? '获取验证码' : '$countdown s',
                          style: TextStyle(color: Color(0xff2455FF)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
          decoration: const BoxDecoration(
            color: Color(0xffffffff),
            boxShadow: [
              BoxShadow(
                color: Color(0xffDFDFDF),
                spreadRadius: .2,
              ),
            ],
          ),
          child: SafeArea(
            child: AuthButton(
              text: '确认注销',
              onPressed: update,
            ),
          )),
    );
  }
}
