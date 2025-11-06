import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'logoff_logic.dart';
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
        title: Text('deleteAccount.authTitle'.tr),
      ),
      body: Column(
        children: [
          Image.asset(
            'assets/images/logoff_detail.png',
            width: 84.w,
          ),
          SizedBox(height: 8.h),
          Text(
            'deleteAccount.securityTip'.tr,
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
                      hintText: hint('verificationCode'),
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
                                ? 'btn.getCode'.tr
                                : '${logic.countdown.value} s',
                            style: TextStyle(color: Color(0xffF9C800)),
                          ),
                        ),
                      ),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return error('verificationCode');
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
        decoration: const BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: Color(0xffDFDFDF),
              spreadRadius: .2,
            ),
          ],
        ),
        child: ConfirmButton(
          text: 'btn.confirm'.tr,
          onPressed: logic.confirm,
        ),
      ),
    );
  }
}
