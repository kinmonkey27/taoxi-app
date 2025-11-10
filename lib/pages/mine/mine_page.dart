import 'package:boss_im/getX/user_logic.dart';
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
    'icon': 'mine_team',
    'title': 'me.myTeam'.tr,
    'page': AppRoutes.teamPage,
  },
  {
    'icon': 'mine_invite_friend',
    'title': 'me.inviteFriends'.tr,
    'page': AppRoutes.invitePage,
  },
  {
    'icon': 'mine_task',
    'title': 'me.taskCenter'.tr,
    'page': AppRoutes.taskPage,
  },
];
final List<Map<String, dynamic>> rightsList = [
  {
    'icon': 'mine_order_shopping',
    'title': 'me.selfOrders'.tr,
    'page': AppRoutes.orderPage,
  },
  {
    'icon': 'mine_order_points',
    'title': 'me.pointsOrders'.tr,
    'page': AppRoutes.orderPointsPage,
  },
];
final List<Map<String, dynamic>> systemList = [
  {
    'icon': 'mine_mall',
    'title': 'me.pointsMall'.tr,
    'page': AppRoutes.goodsPointPage,
  },
  {
    'icon': 'mine_address',
    'title': 'me.addressManagement'.tr,
    'page': AppRoutes.addressPage,
  },
  {
    'icon': 'mine_question',
    'title': 'me.faq'.tr,
    'page': '',
  },
  {
    'icon': 'mine_setting',
    'title': 'me.settings'.tr,
    'page': AppRoutes.settingsPage,
  },
  {
    'icon': 'mine_feedback',
    'title': 'me.feedback'.tr,
    'page': AppRoutes.feedbackPage,
  },
  {
    'icon': 'mine_about_us',
    'title': 'me.aboutUs'.tr,
    'page': AppRoutes.versionPage,
  },
];

class MinePage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  MinePage({super.key});

  final refreshController = RefreshController(initialRefresh: false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: VisibilityDetector(
        key: const Key('Key'), // 固定 key
        onVisibilityChanged: (info) async {
          if (info.visibleFraction > 0.1) {
            user.getInfo();
          }
        },
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xffFCF3B1),
                Color(0xfff5f5f5),
              ],
              stops: [0.0, 0.3],
            ),
          ),
          child: SafeArea(
            child: SmartRefresher(
              controller: refreshController,
              onRefresh: () {
                user.getInfo();
                refreshController.refreshCompleted();
              },
              header: const WaterDropHeader(complete: Text('刷新成功')),
              child: ListView(
                children: [
                  userInfo(),
                  member(),
                  services(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget userInfo() {
    return Obx(
      () => GestureDetector(
        onTap: () => Get.toNamed(AppRoutes.infoPage),
        behavior: HitTestBehavior.translucent,
        child: Container(
          padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
          margin: EdgeInsets.fromLTRB(0, 20.h, 0, 15.h),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30.w,
                backgroundColor: Colors.transparent,
                backgroundImage: NetworkImage(user.userModel.value!.avatar),
              ),
              SizedBox(width: 13.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.userModel.value!.nickname,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 20.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    GestureDetector(
                      onTap: () => copy(user.userModel.value!.referralCode),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: Color(0x80ffffff),
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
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
                              '${'me.inviteCode'.tr}${user.userModel.value?.referralCode ?? ""}',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12.w,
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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget member() {
    return Obx(
      () {
        double progress = user.userModel.value!.growth.myGrowthNum /
            user.userModel.value!.growth.nextStepNeedNum;
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          padding: EdgeInsets.fromLTRB(84.w, 15.h, 15.w, 15.h),
          height: 72.h,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/mine_${user.userModel.value!.grade.titleCode}.png',
              ),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          child: InkWell(
            onTap: () => Get.toNamed(AppRoutes.memberPage),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'me.memberLevelTip'.tr,
                  style: TextStyle(color: Colors.white, fontSize: 12.w),
                ),
                Row(
                  children: [
                    Text(
                      'me.myLevel'.tr,
                      style: TextStyle(color: Colors.white, fontSize: 12.w),
                    ),
                    Image.asset(
                      'assets/images/icons/mine_${user.userModel.value!.grade.titleCode}.png',
                      height: 11.h,
                    ),
                    Container(
                      margin: EdgeInsets.all(4.h),
                      width: 60.w,
                      height: 1.5.h,
                      decoration: BoxDecoration(
                        color: Colors.white54,
                        borderRadius: BorderRadius.circular(.8.r),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            width: 60.w * progress,
                            height: 1.5.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(.8.r),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${user.userModel.value!.growth.myGrowthNum}/${user.userModel.value!.growth.nextStepNeedNum}',
                      style: TextStyle(color: Colors.white, fontSize: 12.w),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget services() {
    return Obx(
      () => Transform.translate(
        offset: Offset(0, -12.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              menuGrid(
                title: 'me.myPoints'.tr,
                list: vipList,
                count: 3,
                num: user.userModel.value!.value.balance.toString(),
              ),
              menuGrid(title: 'me.myOrders'.tr, list: rightsList),
              menuGrid(title: 'me.servicesTools'.tr, list: systemList),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuGrid({
    required String title,
    int? count,
    String? num,
    required List<Map<String, dynamic>> list,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(15.w, 15.h, 6.w, 0),
            child: Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.w,
                    color: Color(0xff1E242E),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                if (num != null)
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.pointsPage),
                    child: Row(
                      children: [
                        Text(
                          num,
                          style: TextStyle(
                            fontSize: 14.w,
                            color: Color(0xff1E242E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Icon(Icons.arrow_right_rounded, size: 28.w),
                      ],
                    ),
                  )
              ],
            ),
          ),
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: count ?? 4,
              childAspectRatio: count == 3 ? 1.5 : 1.2,
            ),
            padding: EdgeInsets.fromLTRB(0, 4.h, 0, 4.h),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              return InkWell(
                onTap: () async {
                  switch (item['title']) {
                    case '常见问题':
                      launchUrl(Uri.parse(
                          'https://oxmqoq88f0.feishu.cn/docx/U5X7dskLEo4LYWxwb4wcYGTon7e?from=from_copylink'));
                      break;
                    default:
                      Get.toNamed(item['page']);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/icons/${item['icon']}.png',
                      width: count == 3 ? 32.w : 37.w,
                    ),
                    if (count == 3) SizedBox(height: 6.h),
                    Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 12.w,
                        color:
                            Color(systemList != list ? 0xff1E242E : 0x901E242E),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
