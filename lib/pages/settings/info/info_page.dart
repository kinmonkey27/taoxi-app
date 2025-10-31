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
        title: const Text('编辑资料'),
      ),
      body: Obx(
        () => SettingView(
          children: [
            RowTile(
              title: '头像',
              img: CircleAvatar(
                radius: 18.w,
                backgroundImage: NetworkImage(user.userModel.value!.avatar),
              ),
              onTap: () => Get.toNamed(AppRoutes.avatarPage),
            ),
            const DividerLine(),
            RowTile(
              title: '昵称',
              subtitle: user.userModel.value?.nickname,
              onTap: () => Get.toNamed(AppRoutes.nicknamePage),
            ),
            const DividerLine(),
            RowTile(
              title: '账号ID',
              subtitle: user.userModel.value!.uuid.toString(),
              icon: Icon(Icons.copy, color: Colors.grey, size: 14.w),
              onTap: () => copy(user.userModel.value!.uuid.toString()),
            ),
            const DividerLine(),
            RowTile(
              title: '邀请码',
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
