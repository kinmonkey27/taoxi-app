import 'package:boss_im/components/authDialog.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/data.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:visibility_detector/visibility_detector.dart';

class WorkPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  WorkPage({super.key});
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
        extendBodyBehindAppBar: true,
        appBar: AppBar(),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/work_bg.png'),
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
            child: EasyRefresh(
              onRefresh: () async {
                await user.getGrade();
                await user.getInfo();
              },
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.infoPage);
                      },
                      behavior: HitTestBehavior.translucent,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 12.h), // 可选添加内边距
                        child: Row(
                          children: [
                            ClipOval(
                              child: Image.network(
                                user.userModel.value!.avatar,
                                width: 60.w,
                                height: 60.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.infoModel.value!.org.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      color: Color(0xff333333),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  if (user.userModel.value!.idAuthStatus == 1)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            copy(user
                                                .userModel.value!.referralCode);
                                          },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 8.w, vertical: 2.h),
                                            decoration: BoxDecoration(
                                              color: Color(0xffffffff),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.1),
                                                  spreadRadius: 3,
                                                  blurRadius: 7,
                                                  offset: Offset(0, 3),
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  '邀请码：${user.userModel.value?.referralCode ?? ""}',
                                                  style: TextStyle(
                                                    color: Color(0xff666666),
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                SizedBox(width: 4.w),
                                                Icon(
                                                  Icons.copy,
                                                  size: 12,
                                                  color: Color(0xff666666),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  else
                                    GestureDetector(
                                      onTap: () {
                                        Get.toNamed(AppRoutes.authPage);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.w),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Color(0xff666666),
                                            width: .5,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          '未认证',
                                          style: TextStyle(
                                            color: Color(0xff666666),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Image.asset(
                              'assets/images/icons/mine_right.png',
                              width: 14.w,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/images/work_${user.infoModel.value?.gradeInfo.grade}.png',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              if (user.userModel.value?.idAuthStatus == 0) {
                                authDialog();
                              } else {
                                user.gradeIndex.value = 0;
                                await user.getGradeData('PERSONAL');
                                await user.changeGrade(user.swiperData[0].uuid,
                                    user.infoModel.value!.orgUuid);
                                Get.toNamed(AppRoutes.vipGradePage);
                              }
                            },
                            behavior: HitTestBehavior.translucent,
                            child: Column(
                              children: [
                                SizedBox(height: 35.h),
                                SizedBox(
                                  height: 75.h,
                                  child: Row(
                                    children: [
                                      gradeColumn(
                                        formatNumber(user
                                                .infoModel.value?.contribute
                                                .toString() ??
                                            '0'),
                                        '贡献值',
                                        user.infoModel.value?.gradeInfo.grade ??
                                            'V0',
                                      ),
                                      gradeColumn(
                                        formatNumber(user.infoModel.value
                                                ?.communityPledge
                                                .toString() ??
                                            '0'),
                                        '社区冻结BTB',
                                        user.infoModel.value?.gradeInfo.grade ??
                                            'V0',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 71.h,
                            child: Row(
                              children: [
                                contributeColumn(
                                  user.infoModel.value?.invite.toString() ??
                                      '0',
                                  '我的分享',
                                  onTap: () {
                                    if (user.userModel.value?.idAuthStatus ==
                                        0) {
                                      authDialog();
                                    } else {
                                      Get.toNamed(
                                          AppRoutes.inviteCommissionsPage);
                                    }
                                  },
                                ),
                                contributeColumn(
                                  formatNumber(
                                      user.infoModel.value?.pledge.toString() ??
                                          '0'),
                                  '冻结积分',
                                  onTap: () {
                                    if (user.userModel.value?.idAuthStatus ==
                                        0) {
                                      authDialog();
                                    } else {
                                      user.index.value = 1;
                                      Get.toNamed(AppRoutes.productsPage);
                                    }
                                  },
                                ),
                                contributeColumn(
                                  formatNumber(
                                      user.infoModel.value?.expend.toString() ??
                                          '0'),
                                  '消费积分',
                                  onTap: () {
                                    user.index.value = 1;
                                    Get.toNamed(AppRoutes.pointsRecordPage);
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    child: Column(
                      children: [
                        settingsColumn(
                          'assets/images/icons/mine_invite.png',
                          '邀请好友',
                          '邀请越多，赚得越多',
                          onTap: () {
                            if (user.userModel.value?.idAuthStatus == 0) {
                              authDialog();
                            } else {
                              Get.toNamed(AppRoutes.inviteFriendPage);
                            }
                          },
                        ),
                        const DividerLine(),
                        settingsColumn(
                          'assets/images/icons/mine_task.png',
                          'BTB任务',
                          '免费领BTB',
                          onTap: () {
                            if (user.userModel.value?.idAuthStatus == 0) {
                              authDialog();
                            } else {
                              Get.toNamed(AppRoutes.btTaskPage);
                            }
                          },
                        ),
                        const DividerLine(),
                        settingsColumn(
                          'assets/images/icons/mine_setting.png',
                          '设置',
                          '',
                          onTap: () {
                            Get.toNamed(AppRoutes.settingsPage);
                          },
                        ),
                        const DividerLine(),
                        settingsColumn(
                          'assets/images/icons/mine_web.png',
                          '官网',
                          '',
                          onTap: () async {
                            await launchUrl(
                                Uri.parse('https://app.bosshome.cn/'));
                          },
                        ),
                        // settingsColumn(
                        //   'assets/images/icons/mine_web.png',
                        //   '商城',
                        //   '',
                        //   onTap: () async {
                        //     Get.toNamed(
                        //       AppRoutes.webViewPage,
                        //       arguments: Item(
                        //         url: 'http://test-shop.bosshome.cn/h5/',
                        //         title: '商城',
                        //       ),
                        //     );
                        //   },
                        // ),
                        const DividerLine(),
                        settingsColumn(
                          'assets/images/icons/mine_feedback.png',
                          '意见反馈',
                          '',
                          onTap: () {
                            Get.toNamed(AppRoutes.feedbackPage);
                          },
                        ),
                        const DividerLine(),
                        settingsColumn(
                          'assets/images/icons/mine_customer.png',
                          '联系客服',
                          '',
                          onTap: () {
                            Get.toNamed(AppRoutes.customerPage);
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget gradeColumn(String topText, String bottomText, String status) {
    Color topTextColor;
    Color bottomTextColor;

    switch (status) {
      case "V0":
        topTextColor = Color(0xff363A3E);
        bottomTextColor = Color(0xff646D77);
        break;
      case "V1":
        topTextColor = Color(0xff1D3B5C);
        bottomTextColor = Color(0xff5C7692);
        break;
      case "V2":
        topTextColor = Color(0xff7E3E1B);
        bottomTextColor = Color(0xff7E3E1B);
        break;
      case "V3":
        topTextColor = Color(0xff4F3706);
        bottomTextColor = Color(0xff7B5F28);
        break;
      case "V4":
        topTextColor = Color(0xffFFFFFF);
        bottomTextColor = Color(0xffB4B8D4);
        break;
      case "V5":
        topTextColor = Color(0xff18104C);
        bottomTextColor = Color(0xff635E88);
        break;
      case "V6":
        topTextColor = Color(0xffFFF0D0);
        bottomTextColor = Color(0xffF9DFC2);
        break;
      default:
        topTextColor = Color(0xffffffff);
        bottomTextColor = Color(0xffffffff);
    }
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            topText,
            style: TextStyle(
                color: topTextColor, fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 4.h),
          Text(
            bottomText,
            style: TextStyle(color: bottomTextColor),
          ),
        ],
      ),
    );
  }

  Widget contributeColumn(String topText, String bottomText,
      {required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.translucent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              topText,
              style: TextStyle(
                color: Color(0xff333333),
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.w),
            Text(
              bottomText,
              style: TextStyle(color: Color(0xff666666), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingsColumn(String leading, String title, String subtitle,
      {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Image.asset(leading, width: 20.w),
            SizedBox(width: 10.w),
            Text(
              title,
              style: TextStyle(color: Color(0xff333333), fontSize: 14.w),
            ),
            Spacer(),
            Text(
              subtitle,
              style: TextStyle(color: Color(0xff666666), fontSize: 12.w),
            ),
            SizedBox(width: 4.w),
            Image.asset(
              'assets/images/icons/mine_right.png',
              width: 14.w,
            ),
          ],
        ),
      ),
    );
  }
}
