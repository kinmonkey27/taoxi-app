import 'dart:async';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GetPayCodePage extends StatefulWidget {
  const GetPayCodePage({super.key});

  @override
  State<GetPayCodePage> createState() => _GetPayCodePageState();
}

class _GetPayCodePageState extends State<GetPayCodePage> {
  final user = Get.find<UserLogic>();

  int countdown = 60;
  bool isEnabled = true;
  Timer? _timer;
  final TextEditingController code = TextEditingController();
  void getCode() async {
    isEnabled = false;
    countdown = 60;
    try {
      await getPayCode({
        'mobile': user.userModel.value!.mobile,
      });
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

  void verifyCode() async {
    try {
      await verifyPayCode({
        'mobile': user.userModel.value!.mobile,
        'mobile_code': code.text,
      });
      Get.toNamed(AppRoutes.payPasswordPage, arguments: {'code': code.text});
    } catch (e) {
      print('Error parsing JSON: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置支付密码'),
      ),
      body: ListView(
        children: [
          ListTile(
            tileColor: const Color(0xffffffff),
            leading: Container(
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(width: .1)),
              ),
              width: 40,
              child: const Text(
                '+86',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
              ),
            ),
            title: Text(
              user.userModel.value!.mobile
                  .replaceAll(RegExp(r'(?<=\d{3})\d(?=\d{4})'), '*'),
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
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
          SizedBox(height: 40.h),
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
            text: '下一步',
            onPressed: verifyCode,
          ),
        ),
      ),
    );
  }
}
