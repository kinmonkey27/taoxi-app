import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/rowTile.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class InfoPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings.editProfile'.tr),
      ),
      body: Obx(
        () => SettingView(
          children: [
            RowTile(
              title: 'settings.avatar'.tr,
              img: CircleAvatar(
                radius: 18.w,
                backgroundImage: NetworkImage(user.userModel.value!.avatar),
              ),
              onTap: () => Get.toNamed(AppRoutes.avatarPage),
            ),
            const DividerLine(),
            RowTile(
              title: 'settings.nickname'.tr,
              subtitle: user.userModel.value?.nickname,
              onTap: () => Get.toNamed(AppRoutes.nicknamePage),
            ),
            const DividerLine(),
            RowTile(
              title: 'settings.accountId'.tr,
              subtitle: user.userModel.value!.uuid.toString(),
              icon: Icon(Icons.copy, color: Colors.grey, size: 14.w),
              onTap: () => copy(user.userModel.value!.uuid.toString()),
            ),
            const DividerLine(),
            RowTile(
              title: 'me.inviteCode'.tr,
              subtitle: user.userModel.value?.referralCode ?? '',
              icon: Icon(Icons.copy, color: Colors.grey, size: 14.w),
              onTap: () => copy(user.userModel.value?.referralCode ?? ''),
            ),
          ],
        ),
      ),
    );
  }
}
