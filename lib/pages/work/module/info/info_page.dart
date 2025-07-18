import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/data.dart';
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
      key: const Key('key'), // 固定 key
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          user.getGrade();
          user.getInfo();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('editProfile'.tr),
        ),
        body: Obx(() {
          List<Item> data = [
            Item(
              title: 'avatar'.tr,
              page: AppRoutes.avatarPage,
            ),
            Item(
              title: 'nickname'.tr,
              trailing: user.userModel.value?.nickname,
              page: AppRoutes.nicknamePage,
            ),
            if (user.userModel.value!.mobile.isNotEmpty)
              Item(
                title: 'mobile'.tr,
                trailing:
                    user.userModel.value!.mobile.replaceRange(3, 7, '****'),
              ),
            if (user.userModel.value!.email.isNotEmpty)
              Item(
                title: 'email'.tr,
                trailing: user.userModel.value!.email,
              ),
            Item(
              title: 'bossId'.tr,
              trailing: user.userModel.value?.numberId.toString(),
            ),
            if (user.userModel.value!.idAuthStatus == 1)
              Item(
                title: 'invitationCode'.trArgs(['']),
                trailing: user.userModel.value?.referralCode ?? '',
              ),
            Item(
              title: 'myQrCode'.tr,
              page: AppRoutes.myCodePage,
            ),
            Item(
              title: 'realNameVerification'.tr,
              trailing: user.userModel.value?.idAuthStatus == 1
                  ? ' verified'.tr
                  : 'notVerified'.tr,
              page: AppRoutes.authPage,
            ),
          ];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
            ),
            clipBehavior: Clip.hardEdge,
            child: ListView.separated(
              itemCount: data.length,
              separatorBuilder: (context, index) => const DividerLine(),
              itemBuilder: (BuildContext context, int index) {
                final item = data[index];
                return ListTile(
                  tileColor: Color(0xffffffff),
                  leading: Text(
                    item.title,
                    style: const TextStyle(fontSize: 14),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (item.title == 'avatar'.tr)
                        ClipOval(
                          child: Image.network(
                            user.userModel.value!.avatar,
                            width: 36.w,
                            height: 36.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      if (item.title == 'myQrCode'.tr)
                        Image.asset(
                          'assets/images/icons/qrcode.png',
                          width: 20,
                        ),
                      if (item.title == 'realNameVerification'.tr &&
                          user.userModel.value?.idAuthStatus == 1)
                        Image.asset(
                          'assets/images/icons/info_auth.png',
                          width: 16,
                        ),
                      Flexible(
                        child: Text(
                          item.trailing ?? '',
                          style: const TextStyle(
                            color: Color(0xff666666),
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      item.page != null
                          ? Image.asset(
                              'assets/images/icons/navigate.png',
                              width: 14,
                            )
                          : Icon(Icons.copy,
                              color: Color(0xff999999), size: 14),
                    ],
                  ),
                  onTap: () {
                    if (item.page?.isNotEmpty == true) {
                      Get.toNamed(item.page!, arguments: {'type': 0});
                    } else {
                      copy(item.trailing!);
                    }
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                        top: Radius.circular(index == 0 ? 16 : 0)),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
