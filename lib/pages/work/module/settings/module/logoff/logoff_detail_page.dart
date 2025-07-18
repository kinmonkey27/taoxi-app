import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/module/settings/module/logoff/logoff_logic.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoffDetailPage extends StatefulWidget {
  const LogoffDetailPage({super.key});

  @override
  State<LogoffDetailPage> createState() => _LogoffDetailState();
}

class _LogoffDetailState extends State<LogoffDetailPage> {
  final user = Get.find<UserLogic>();
  final logic = Get.find<LogoffLogic>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('deactivationVerification'.tr),
      ),
      body: Column(
        children: [
          Image.asset(
            'assets/images/icons/logoff_detail.png',
            width: 84.w,
          ),
          SizedBox(height: 8.h),
          Text(
            'phoneVerificationRequired'.tr,
            style: TextStyle(fontSize: 14, color: Color(0xff333333)),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          Obx(
            () => Form(
              key: logic.formKey,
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
                    decoration: InputDecoration(
                      hintText: 'enterVerificationCode'.tr,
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
                        onTap: () =>
                            logic.isEnabled.value ? logic.getCode() : null,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border(left: BorderSide(width: .1)),
                          ),
                          margin: EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          width: 100,
                          child: Text(
                            logic.isEnabled.value
                                ? 'getVerificationCode'.tr
                                : '${logic.countdown.value} s',
                            style: TextStyle(color: Color(0xff2455FF)),
                          ),
                        ),
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty) return '验证码不能为空';
                      return null; // 返回 null 表示校验通过
                    },
                    onChanged: (value) => logic.code.value = value,
                  ),
                ],
              ),
            ),
          )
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
            text: 'confirmDeactivation'.tr,
            onPressed: logic.logoff,
          ),
        ),
      ),
    );
  }
}
