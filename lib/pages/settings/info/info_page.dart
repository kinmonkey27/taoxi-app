import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/rowTile.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

class InfoPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('PointsPageKey'), // 固定 key
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          user.getInfo();
        }
      },
      child: Scaffold(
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
                title: '个人BOSS号',
                subtitle: user.userModel.value?.numberId.toString(),
                icon: Icon(Icons.copy, color: Color(0xff999999), size: 14.w),
                onTap: () => copy(user.userModel.value!.numberId.toString()),
              ),
              const DividerLine(),
              RowTile(
                title: '邀请码',
                subtitle: user.userModel.value?.referralCode ?? '',
                icon: Icon(Icons.copy, color: Color(0xff999999), size: 14.w),
                onTap: () => copy(user.userModel.value?.referralCode ?? ''),
              ),
              const DividerLine(),
              RowTile(
                title: '我的二维码',
                img: Image.asset(
                  'assets/images/icons/qrcode.png',
                  width: 20,
                ),
                onTap: () => Get.toNamed(AppRoutes.myCodePage),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
