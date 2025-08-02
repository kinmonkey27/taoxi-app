import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:boss_im/components/rowTile.dart';

class PaySettingsPage extends StatelessWidget {
  const PaySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Get.find<UserLogic>();
    return Scaffold(
        appBar: AppBar(
          title: const Text('支付设置'),
        ),
        body: Obx(
          () => SettingView(
            children: [
              RowTile(
                title: '实名认证',
                subtitle:
                    user.userModel.value?.idAuthStatus == 1 ? '已认证' : '未认证',
              ),
              const DividerLine(),
              RowTile(
                title: '手机号',
                subtitle:
                    user.userModel.value!.mobile.replaceRange(3, 7, '****'),
              ),
              const DividerLine(),
              RowTile(
                title: '支付密码',
                subtitle:
                    user.userModel.value?.securePwdIsSeted == 1 ? '已设置' : '未设置',
                onTap: () => Get.toNamed(AppRoutes.getPayCodePage),
              ),
            ],
          ),
        ));
  }
}
