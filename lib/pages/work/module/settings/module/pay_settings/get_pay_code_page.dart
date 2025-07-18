import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/module/settings/module/pay_settings/pay_settings_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GetPayCodePage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<PaySettingsLogic>();

  GetPayCodePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('setPaymentPassword'.tr),
      ),
      body: Obx(
        () => ListView(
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
              decoration: InputDecoration(
                hintText: 'input'.trArgs([
                  'invitationCode'.trArgs(['']),
                ]),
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
                  onTap: () => logic.isEnabled.value ? logic.getCode() : null,
                  behavior: HitTestBehavior.translucent,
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
              onChanged: (value) => logic.code.value = value,
            ),
            SizedBox(height: 40.h),
          ],
        ),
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
            text: 'nextStep'.tr,
            onPressed: logic.verifyCode,
          ),
        ),
      ),
    );
  }
}
