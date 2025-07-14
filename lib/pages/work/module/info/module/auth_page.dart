import 'dart:async';
import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/module/settings/module/protocol/protocol_detail_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final user = Get.find<UserLogic>();

  final formKey = GlobalKey<FormState>();
  final GlobalKey<FormFieldState<String>> phoneKey =
      GlobalKey<FormFieldState<String>>();
  bool isChecked = false;
  int? authStatus;
  final TextEditingController name = TextEditingController();
  final TextEditingController idCard = TextEditingController();

  Future<void> update() async {
    if (!isChecked) {
      ToastTitle.showToast('请先阅读并同意实名认证服务协议');
      return;
    }
    if (formKey.currentState!.validate()) {
      try {
        await realNameAuth({
          "c_type": 'IDCARD',
          "real_name": name.text,
          "id_no": idCard.text,
        });
        ToastTitle.showToast('认证成功');
        Get.back();
        await user.getInfo();
      } catch (e) {
        print(e);
        print('object123');
      }
    }
  }

  Future<void> getInfo() async {
    try {
      authStatus = user.userModel.value?.idAuthStatus;
      if (authStatus == 1) {
        final data = await getAuthInfo();
        setState(() {
          name.text = data['real_name'];
          idCard.text = data['id_number'];
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    name.text = '';
    idCard.text = '';
    getInfo();
  }

  @override
  void dispose() {
    name.dispose();
    idCard.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('实名认证'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  )),
              child: Row(
                children: [
                  Text('证件类型'),
                  Spacer(),
                  Text(
                    '居民身份证',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const DividerLine(),
            TextFormField(
              controller: name,
              readOnly: authStatus == 1 ? true : false,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                prefixIcon: Container(
                  padding: const EdgeInsets.only(left: 16),
                  alignment: Alignment.centerLeft,
                  width: 100,
                  child: const Text('真实姓名'),
                ),
                hintText: '请输入',
                filled: true,
                fillColor: const Color(0xffffffff),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                  borderSide: BorderSide.none,
                ),
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '真实姓名不能为空';
                }
                return null; // 返回 null 表示校验通过
              },
            ),
            const DividerLine(),
            TextFormField(
              controller: idCard,
              readOnly: authStatus == 1 ? true : false,
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                prefixIcon: Container(
                  padding: const EdgeInsets.only(left: 16),
                  alignment: Alignment.centerLeft,
                  width: 100,
                  child: const Text('身份证号'),
                ),
                hintText: '请输入',
                filled: true,
                fillColor: const Color(0xffffffff),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(0),
                  borderSide: BorderSide.none,
                ),
              ),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '身份证号不能为空';
                }
                if (value.length != 18) {
                  return '请输入18位身份证号';
                }
                return null; // 返回 null 表示校验通过
              },
            ),
            const DividerLine(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16.h),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
              ),
              child: Row(
                children: [
                  Text('手机号'),
                  Spacer(),
                  Text(
                    user.userModel.value!.mobile,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: authStatus != 1
          ? SizedBox(
              // height: 120.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isChecked = !isChecked;
                          });
                        },
                        child: Image.asset(
                          isChecked
                              ? 'assets/images/icons/check_true.png'
                              : 'assets/images/icons/check_false.png',
                          width: 16,
                        ),
                      ),
                      SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isChecked = !isChecked;
                          });
                        },
                        child: Text(
                          '我已阅读并同意',
                          style: TextStyle(fontSize: 12.w),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.protocolDetailPage,
                              arguments: Protocol(code: 'auth'));
                        },
                        child: Text(
                          '《实名认证服务协议》',
                          style: TextStyle(
                              color: const Color(0xff2455FF), fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Container(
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
                        text: '提交',
                        onPressed: update,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
