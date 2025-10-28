import 'package:boss_im/widget/button.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';

class InvitePage extends StatelessWidget {
  final user = Get.find<UserLogic>();

  InvitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text('邀请好友')),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/invite_friend_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              Image.asset(
                'assets/images/invite_banner.png',
                width: double.infinity,
              ),
              poster(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }

  Widget poster() {
    return Transform.translate(
      offset: Offset(0, -24.h),
      child: Obx(
        () => RepaintBoundary(
          key: globalKey,
          child: Container(
            height: 448.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/invite_poster_bg.png'),
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 50.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 18.w,
                      backgroundColor: Colors.transparent,
                      backgroundImage:
                          NetworkImage(user.userModel.value!.avatar),
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.infoModel.value!.org.title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '分享二维码或链接给好友'.tr,
                          style: TextStyle(fontSize: 13.w),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
                Container(
                  width: 180.w,
                  height: 180.h,
                  decoration: BoxDecoration(
                    color: Color(0xfffaefd6),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  padding: EdgeInsets.all(8.w),
                  child: Container(
                    width: 168.w,
                    height: 168.h,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: QrImageView(
                      data:
                          'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}',
                      version: QrVersions.auto,
                    ),
                  ),
                ),
                SizedBox(height: 28.h),
                Image.asset(
                  'assets/images/invite_poster_code.png',
                  height: 16.h,
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      user.userModel.value!.referralCode,
                      style: TextStyle(
                        color: Color(0xff333333),
                        fontSize: 25.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SaveButton(
                      onPressed: () => copy(user.userModel.value!.referralCode),
                      text: '复制',
                      fontColor: Color(0xffFF8D01),
                      bgColor: Color(0xfffef6e7),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget bottomNavigation() {
    return Container(
      padding: EdgeInsets.fromLTRB(15.w, 8.h, 15.w, 36.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: Offset(0, -2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ConfirmButton(
              color: const Color(0x101E242E),
              isPadding: false,
              text: '复制邀请口令'.tr,
              onPressed: () {
                final String code = user.userModel.value!.referralCode;
                final String link =
                    'https://app.bosshome.cn/qrcode/?code=$code';
                final String text = '''
${"referralCode".trArgs([code])}
${"step1".trArgs([link])}
${"step2".tr}
${"step3".tr}
''';
                copy(text);
              },
            ),
          ),
          SizedBox(width: 10.h),
          Expanded(
            flex: 3,
            child: ConfirmButton(
              isPadding: false,
              text: '保存二维码'.tr,
              onPressed: savePoster,
            ),
          ),
        ],
      ),
    );
  }
}
