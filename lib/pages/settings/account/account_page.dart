import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/rowTile.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AccountPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('账号与安全'),
      ),
      body: SettingView(
        children: [
          RowTile(
            title: '手机号',
            subtitle: user.userModel.value!.mobile.replaceRange(3, 7, '****'),
          ),
          const DividerLine(),
          RowTile(
            title: '邮箱',
            subtitle: user.userModel.value!.email,
          ),
          const DividerLine(),
          RowTile(
              title: '实名认证',
              subtitle:
                  user.userModel.value?.idAuthStatus == 1 ? ' 已认证' : '未认证',
              onTap: () => Get.toNamed(AppRoutes.authPage)),
          Container(
            height: 10.h,
            color: Color(0xfff5f5f5),
          ),
          RowTile(
            title: '账户注销',
            onTap: () => Get.toNamed(AppRoutes.logoffAccountPage),
          ),
        ],
      ),
    );
  }
}
