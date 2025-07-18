import 'package:boss_im/components/button.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';

class InviteFriendPage extends StatelessWidget {
  final user = Get.find<UserLogic>();

  InviteFriendPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/invite_friend_bg.png'),
              fit: BoxFit.cover),
        ),
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          children: [
            AppBar(),
            Image.asset(
              'assets/images/invite_banner.png',
              width: double.infinity,
            ),
            SizedBox(height: 4.h),
            Container(
              height: 296.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/images/invite_message_bg.png'),
                    fit: BoxFit.fitHeight),
              ),
              child: Column(
                children: [
                  SizedBox(height: 84.h),
                  Text(
                    'myInviteLink'.tr,
                    style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff333333),
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                    margin: EdgeInsets.symmetric(horizontal: 36.w),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            copy(
                                'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}');
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(width: .4.w),
                              ),
                            ),
                            padding: EdgeInsets.only(left: 8.w),
                            margin: EdgeInsets.only(left: 8.w),
                            child: Text(
                              'copy'.tr,
                              style: TextStyle(color: Color(0xff2455FF)),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      copy(
                          'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}');
                    },
                    child: Container(
                      color: Colors.transparent,
                      height: 56.h,
                      width: double.infinity,
                    ),
                  ),
                  Text(
                    'invitationCode'
                        .trArgs([user.userModel.value!.referralCode]),
                    style: TextStyle(
                      color: Color(0xffffffff),
                    ),
                  ),
                  SizedBox(height: 14.h)
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 25.h),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: steps(
                        'invite_step_01', 'sendLink'.tr, 'copyAndSendLink'.tr),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Image.asset(
                      'assets/images/icons/invite_right.png',
                      width: 30.w,
                    ),
                  ),
                  Expanded(
                    child: steps('invite_step_02', 'downloadApp'.tr,
                        'downloadAndVerify'.tr),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Image.asset(
                      'assets/images/icons/invite_right.png',
                      width: 30.w,
                    ),
                  ),
                  Expanded(
                      child: steps('invite_step_03', 'claimReward'.tr,
                          'claimWithFriend'.tr)),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x50ffffff),
                Color(0x00ffffff),
              ]),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16),
          ),
          border: Border.all(width: 1.5.w, color: Colors.white),
        ),
        height: 120.h,
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Get.dialog(
                    AlertDialog(
                      contentPadding: EdgeInsets.zero,
                      backgroundColor: Colors.transparent,
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Obx(
                            () => RepaintBoundary(
                              key: globalKey,
                              child: Container(
                                width: 306.w,
                                height: 400.h,
                                decoration: BoxDecoration(
                                  image: const DecorationImage(
                                    image: AssetImage(
                                        'assets/images/invite_poster_bg.png'),
                                    fit: BoxFit.fitWidth,
                                    alignment: Alignment.topCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 32.w),
                                child: Column(
                                  children: [
                                    SizedBox(height: 102.h),
                                    Row(
                                      children: [
                                        Spacer(),
                                        Container(
                                          width: 202.w,
                                          height: 140.h,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/images/invite_poster_qrcode_bg.png'),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          child: Center(
                                            child: Container(
                                              margin:
                                                  EdgeInsets.only(right: 62.w),
                                              width: 122.w,
                                              height: 122.h,
                                              decoration: BoxDecoration(
                                                color: Color(0xffffffff),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: QrImageView(
                                                data:
                                                    'https://app.bosshome.cn/qrcode/?code=${user.userModel.value!.referralCode}',
                                                version: QrVersions.auto,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'scanToRegister'.tr,
                                      style: TextStyle(
                                        color: Color(0xff666666),
                                        fontSize: 12.h,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 8.h),
                                    Image.asset(
                                      'assets/images/invite_poster_code.png',
                                      height: 16.h,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      user.userModel.value!.referralCode,
                                      style: TextStyle(
                                        color: Color(0xff333333),
                                        fontSize: 25.h,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8.w, vertical: 4.h),
                                      decoration: BoxDecoration(
                                        color: Color(0xffe6eefe),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'inviter'.trArgs(
                                            [user.infoModel.value!.org.title]),
                                        style: TextStyle(
                                          color: Color(0xff0066FF),
                                          fontSize: 11.w,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 64.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 56.w),
                            child: AuthButton(
                                text: 'saveToAlbum'.tr,
                                onPressed: () {
                                  savePoster();
                                  Get.back();
                                }),
                          )
                        ],
                      ),
                    ),
                  );
                },
                behavior: HitTestBehavior.translucent,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/icons/invite_qr_code.png',
                      width: 44.w,
                    ),
                    SizedBox(height: 8.h),
                    Text('qrCode'.tr),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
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
                behavior: HitTestBehavior.translucent,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/icons/invite_invite_password.png',
                      width: 44.w,
                    ),
                    SizedBox(height: 8.h),
                    Text('inviteCommand'.tr),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  copy(user.userModel.value!.referralCode);
                },
                behavior: HitTestBehavior.translucent,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/icons/invite_invite_code.png',
                      width: 44.w,
                    ),
                    SizedBox(height: 8.h),
                    Text('invitationCode'.trArgs([''])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget steps(String img, String title, String subtitle) {
    return Column(
      children: [
        Image.asset('assets/images/icons/$img.png', width: 50.w),
        SizedBox(height: 8.h),
        Text(
          title,
          style: TextStyle(
            color: Color(0xff333333),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          width: 170.w,
          child: Text(
            subtitle,
            style: TextStyle(
              color: Color(0xff666666),
            ),
            textAlign: TextAlign.center,
            softWrap: true,
          ),
        )
      ],
    );
  }
}
