import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/tribe/tribe_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:visibility_detector/visibility_detector.dart';

final List<Map<String, dynamic>> vipList = [
  {
    'icon': 'mine_invite',
    'title': '我的邀请',
    'page': AppRoutes.inviteCommissionsPage,
  },
  {
    'icon': 'mine_invite_friend',
    'title': '邀请好友',
    'page': AppRoutes.inviteFriendPage,
  },
  {
    'icon': 'mine_contribute',
    'title': '我的贡献值',
    'page': AppRoutes.contributionPage,
  },
  {
    'icon': 'mine_center',
    'title': '算力中心',
    'page': AppRoutes.productsPage,
  },
];
final List<Map<String, dynamic>> systemList = [
  {
    'icon': 'mine_task',
    'title': '任务中心',
    'page': AppRoutes.btTaskPage,
  },
  {
    'icon': 'mine_task',
    'title': '我的部落',
    'page': AppRoutes.tribePage,
  },
  {
    'icon': 'mine_web',
    'title': '官网',
    'page': '',
  },
  {
    'icon': 'mine_feedback',
    'title': '意见反馈',
    'page': AppRoutes.feedbackPage,
  },
  {
    'icon': 'mine_customer',
    'title': '联系客服',
    'page': AppRoutes.customerPage,
  },
  {
    'icon': 'mine_question',
    'title': '常见问题',
    'page': '',
  },
  {
    'icon': 'mine_qualifications',
    'title': '营业资质',
    'page': AppRoutes.licensePage,
  },
  {
    'icon': 'mine_setting',
    'title': '设置',
    'page': AppRoutes.settingsPage,
  },
  {
    'icon': 'mine_about_us',
    'title': '关于我们',
    'page': AppRoutes.versionPage,
  },
];
var style = TextStyle(
  fontSize: 16.w,
  color: Color(0xff1E242E),
  fontWeight: FontWeight.bold,
);

class WorkPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final tribe = Get.find<TribeLogic>();
  WorkPage({super.key});

  final RefreshController refreshController =
      RefreshController(initialRefresh: false);
  late final List<Map<String, dynamic>> rightsList = [
    {
      'icon': Obx(
        () => Text(
          formatNumber(user.infoModel.value?.valueOrg.total.toString() ?? '0'),
          style: style,
        ),
      ),
      'title': 'BTB',
      'page': AppRoutes.pointsPage,
    },
    {
      'icon': Obx(() => Text(
            formatNumber(
                user.infoModel.value?.valueOrg.shopBalance.toString() ?? '0'),
            style: style,
          )),
      'title': '消费金',
      'page': AppRoutes.pointsPage,
    },
    {
      'icon': Obx(() => Text(
            formatNumber(
                user.infoModel.value?.valueOrg.bttBalance.toString() ?? '0'),
            style: style,
          )),
      'title': 'BTT',
      'page': AppRoutes.pointsPage,
    },
  ];
  @override
  Widget build(BuildContext context) {
    final nextGrade = user.infoModel.value!.nextGrade;
    final rate = double.parse(nextGrade.rate.replaceAll('%', '')) / 100;
    final currentProgress = rate * nextGrade.nextNum;
    return VisibilityDetector(
      key: const Key('Key'), // 固定 key
      onVisibilityChanged: (info) async {
        if (info.visibleFraction > 0.5) {
          // user.getGrade();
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
            child: Obx(() => SmartRefresher(
                  controller: refreshController,
                  onRefresh: () {
                    user.getGrade();
                    refreshController.refreshCompleted();
                  },
                  header: const WaterDropHeader(
                    complete: Text('刷新成功'),
                  ),
                  child: ListView(
                    children: [
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.infoPage),
                        behavior: HitTestBehavior.translucent,
                        child: Container(
                          padding: EdgeInsets.fromLTRB(15.h, 15.h, 0, 15.h),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30.w,
                                backgroundColor: Colors.transparent,
                                backgroundImage:
                                    NetworkImage(user.userModel.value!.avatar),
                              ),
                              SizedBox(width: 15.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          user.infoModel.value!.org.title,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 20.w,
                                            color: Color(0xff333333),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Spacer(),
                                        InkWell(
                                          onTap: () =>
                                              Get.toNamed(AppRoutes.btTaskPage),
                                          child: Image.asset(
                                            'assets/images/mine_sign.png',
                                            width: 81.w,
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 4.h),
                                    if (user.userModel.value!.idAuthStatus == 1)
                                      GestureDetector(
                                        onTap: () => copy(
                                            user.userModel.value!.referralCode),
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.w, vertical: 2.h),
                                          decoration: BoxDecoration(
                                            color: Color(0xffffffff),
                                            borderRadius:
                                                BorderRadius.circular(12.r),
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
                                                size: 12.w,
                                                color: Color(0xff666666),
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                    else
                                      GestureDetector(
                                        onTap: () =>
                                            Get.toNamed(AppRoutes.authPage),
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
                                              fontSize: 12.w,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      GestureDetector(
                        onTap: () async {
                          if (user.userModel.value?.idAuthStatus == 0) {
                            authDialog();
                          } else {
                            user.gradeIndex.value = 0;
                            await user.getGradeData();
                            await user.changeGrade(user.swiperData[0].uuid);
                            Get.toNamed(AppRoutes.vipGradePage);
                          }
                        },
                        behavior: HitTestBehavior.translucent,
                        child: AspectRatio(
                          aspectRatio: 345 / 76,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 15.w),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/mine_${user.infoModel.value?.gradeInfo.grade}.png',
                                ),
                                fit: BoxFit.fill,
                              ),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 85.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 15.h),
                                      Text(
                                        '会员等级越高，奖励越多哦',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            '我的等级 ',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          Image.asset(
                                            'assets/images/icons/mine_${user.infoModel.value?.gradeInfo.grade}.png',
                                            height: 11.h,
                                          ),
                                          Container(
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 8.w),
                                            width: 60.w,
                                            height: 1.5.h,
                                            child: LinearProgressIndicator(
                                              value: double.parse(user.infoModel
                                                      .value!.nextGrade.rate
                                                      .replaceAll('%', '')) /
                                                  100,
                                              backgroundColor: Colors.grey,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            '${formatNumber(currentProgress.toString())}/${formatNumber(nextGrade.nextNum.toString())}',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.w),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(0, -24.h),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(15.r),
                            ),
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xffEDF1F8),
                                Color(0xfff5f5f5),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x30666666),
                                blurRadius: 3.r,
                                spreadRadius: 1.r,
                                offset: Offset(0, -3.r),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: 10.h),
                              menuGrid(title: '我的权益', list: rightsList),
                              menuGrid(title: '会员详情', list: vipList),
                              menuGrid(list: systemList),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ),
        ),
      ),
    );
  }

  Widget menuGrid({
    String? title,
    required List<Map<String, dynamic>> list,
  }) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Container(
              padding: EdgeInsets.fromLTRB(15, 15, 0, 0),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.w,
                  color: Color(0xff1E242E),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          GridView.count(
            crossAxisCount: rightsList == list ? 3 : 4,
            childAspectRatio: rightsList == list ? 2 : 1.2,
            padding: EdgeInsets.symmetric(vertical: 8.h),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(list.length, (index) {
              final item = list[index];

              return InkWell(
                onTap: () async {
                  if (title != null &&
                      user.userModel.value?.idAuthStatus == 0) {
                    authDialog();
                    return;
                  }
                  switch (item['title']) {
                    case '我的部落':
                      tribe.type.value = 1;
                      tribe.baseLogic.onRefresh();
                      await Get.toNamed(item['page']);
                      tribe.type.value = 0;
                      tribe.baseLogic.onRefresh();
                      break;
                    case '官网':
                      launchUrl(Uri.parse('https://app.bosshome.cn/'));
                      break;
                    case '常见问题':
                      launchUrl(Uri.parse(
                          'https://oxmqoq88f0.feishu.cn/docx/U5X7dskLEo4LYWxwb4wcYGTon7e?from=from_copylink'));
                      break;
                    default:
                      user.index.value = index;
                      Get.toNamed(item['page']);
                  }
                },
                child: Row(
                  children: [
                    if (index != 0 && rightsList == list)
                      Container(
                        width: .1.w,
                        height: 28.h,
                        color: Color(0xff666666),
                      ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (rightsList == list)
                            Container(
                              padding: EdgeInsets.only(bottom: 4.h),
                              child: item['icon'],
                            )
                          else
                            Image.asset(
                              'assets/images/icons/${item['icon']}.png',
                              width: 37.w,
                            ),
                          Text(
                            item['title'],
                            style: TextStyle(
                              fontSize: 12.w,
                              color: Color(
                                  vipList == list ? 0xff1E242E : 0x801E242E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
