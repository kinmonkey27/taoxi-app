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
        title: const Text('支付设置'),
      ),
      body: Obx(
        () => ListView(
          children: [
            ListTile(
              tileColor: Color(0xffffffff),
              title: Row(
                children: [
                  Text(
                    '实名认证',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  Text(
                    user.userModel.value?.idAuthStatus == 1 ? '已认证' : '未认证',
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
                    '手机号',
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
                  const Text(
                    '支付密码',
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                  Spacer(),
                  Text(
                    user.userModel.value?.securePwdIsSeted == 1 ? '已设置' : '未设置',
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
