import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaySettingsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();

  PaySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('paymentSettings'.tr),
      ),
      body: Obx(
        () => ListView(
          children: [
            ListTile(
              tileColor: Color(0xffffffff),
              title: Row(
                children: [
                  Text(
                    'realNameVerification'.tr,
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  Text(
                    user.userModel.value?.idAuthStatus == 1
                        ? 'verified'.tr
                        : 'notVerified'.tr,
                    style:
                        const TextStyle(fontSize: 14, color: Color(0xff514f57)),
                  ),
                ],
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(15.r),
                ),
              ),
            ),
            const DividerLine(),
            ListTile(
              tileColor: Color(0xffffffff),
              title: Row(
                children: [
                  Text(
                    'mobile'.tr,
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  Text(
                    user.userModel.value!.mobile,
                    style:
                        const TextStyle(fontSize: 14, color: Color(0xff514f57)),
                  ),
                ],
              ),
            ),
            const DividerLine(),
            ListTile(
              tileColor: Color(0xffffffff),
              title: Row(
                children: [
                  Text(
                    'paymentPassword'.tr,
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  Text(
                    user.userModel.value?.securePwdIsSeted == 1
                        ? 'configured'.tr
                        : 'notConfigured'.tr,
                    style:
                        const TextStyle(fontSize: 14, color: Color(0xff514f57)),
                  ),
                  SizedBox(width: 4.w),
                  Image.asset(
                    'assets/images/icons/navigate.png',
                    width: 14.w,
                  ),
                ],
              ),
              onTap: () {
                Get.toNamed(AppRoutes.getPayCodePage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
