import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VipGradePage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  VipGradePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('memberLevel'.tr),
        actions: [
          TextButton(
            onPressed: () {
              Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: {'code': 'rule'});
            },
            child: Text(
              'rule'.tr,
              style: TextStyle(fontSize: 14, color: Color(0xff333333)),
            ),
          )
        ],
      ),
      body: Obx(() {
        final List<Map<String, dynamic>> list = [
          {
            'title': 'directInviteReward'.tr,
            'value': user.swiperData[user.gradeIndex.value].directCommissionRate
          },
          {
            'title': 'communityReward'.tr,
            'value': user.swiperData[user.gradeIndex.value].commissionRate
          },
          {
            'title': 'discountCoefficient'.tr,
            'value': user.swiperData[user.gradeIndex.value].discount
          },
          {'title': 'dedicatedCustomerService'.tr, 'value': '0'},
        ];
        return Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  'assets/images/grade_vip_${user.gradeIndex.value == 0 ? user.infoModel.value!.gradeInfo.grade : user.gradeInfoModel.value!.chooseGradeInfo.grade}.png'),
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
              bottom: false,
              child: ListView(
                children: [
                  AspectRatio(
                    aspectRatio: 350 / 220,
                    child: Swiper(
                      itemBuilder: (BuildContext context, int index) {
                        return Stack(
                          children: <Widget>[
                            Image.network(
                              user.swiperData[index].thumb,
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              bottom: 8.h,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 90.h,
                                alignment: Alignment.center,
                                child: GridView.builder(
                                  itemCount: 4, // 图标数量
                                  physics:
                                      NeverScrollableScrollPhysics(), // 禁用滚动
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 4),
                                  itemBuilder: (context, index) {
                                    return GridTile(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Stack(
                                            children: [
                                              Image.asset(
                                                'assets/images/icons/vip_icon_0${index + 1}.png',
                                                width: 40.w,
                                              ),
                                              if (double.parse(
                                                      list[index]['value']) >
                                                  0)
                                                Positioned.fill(
                                                  child: Align(
                                                    alignment:
                                                        Alignment(0, 1.5),
                                                    child: Container(
                                                      width: 32.w,
                                                      height: 16.h,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xfffcf2e0),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.h),
                                                        border: Border.all(
                                                          color: const Color(
                                                              0xffe9c478),
                                                          width: 1.w,
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          '${(double.parse(list[index]['value']) * 100).toStringAsFixed(0)}%',
                                                          style: TextStyle(
                                                              fontSize: 10,
                                                              color: Color(
                                                                  0xffae803b)),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          SizedBox(height: 8.h),
                                          Text(
                                            list[index]['title'],
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Color(0xff333333),
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Positioned.fill(
                              child: Align(
                                alignment: Alignment(-1, -.85),
                                child: Container(
                                  width: 56.w,
                                  height: 18.h,
                                  child: Center(
                                    child: Text(
                                      index == 0
                                          ? 'currentLevel'.tr
                                          : 'notAchieved'.tr,
                                      style: TextStyle(
                                          fontSize: 10,
                                          color: index ==
                                                      user.swiperData.length -
                                                          1 ||
                                                  index ==
                                                      user.swiperData.length - 3
                                              ? Color(0xffffffff)
                                              : Color(0xff333333)),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        );
                      },
                      viewportFraction: 0.92,
                      scale: 0.96,
                      itemCount: user.swiperData.length,
                      loop: false, // 禁用循环
                      onIndexChanged: (index) async {
                        user.gradeIndex.value = index;
                        await user.changeGrade(user.swiperData[index].uuid,
                            user.infoModel.value!.orgUuid);
                      },
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 232.h,
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/grade_vip_bg.png'),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            user.gradeIndex.value == 0
                                ? 'upgradeGoal'.tr
                                : user.gradeInfoModel.value!.nextTitle,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xff333333),
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        Spacer(),
                        Text(
                          'estimatedEarningsIncrease'.tr,
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xff999999),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        gradeColumn(
                          'assets/images/grade_contribute.png',
                          'contributionValue'.tr,
                          'targetValue'.trArgs([
                            formatNumber(user
                                .gradeInfoModel.value!.nextContribution.nextNum
                                .toString())
                          ]),
                          formatNumber(
                              user.infoModel.value!.contribute.toString()),
                          formatNumber(user
                              .swiperData[(user.gradeIndex.value == 0 &&
                                      user.swiperData.length != 1)
                                  ? 1
                                  : user.gradeIndex.value]
                              .minContribution
                              .toString()),
                          double.parse(user.infoModel.value!.contribute) /
                              user
                                  .swiperData[(user.gradeIndex.value == 0 &&
                                          user.swiperData.length != 1)
                                      ? 1
                                      : user.gradeIndex.value]
                                  .minContribution,
                        ),
                        gradeColumn(
                          'assets/images/grade_freeze.png',
                          'communityFrozenBtb'.tr,
                          'targetValue'.trArgs([
                            formatNumber(user
                                .gradeInfoModel.value!.nextPledge.nextNum
                                .toString())
                          ]),
                          formatNumber(
                              user.infoModel.value!.communityPledge.toString()),
                          formatNumber(user
                              .swiperData[(user.gradeIndex.value == 0 &&
                                      user.swiperData.length != 1)
                                  ? 1
                                  : user.gradeIndex.value]
                              .minPledge
                              .toString()),
                          double.parse(user.infoModel.value!.communityPledge) /
                              user
                                  .swiperData[(user.gradeIndex.value == 0 &&
                                          user.swiperData.length != 1)
                                      ? 1
                                      : user.gradeIndex.value]
                                  .minPledge,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Container(
                      decoration: BoxDecoration(
                        color: Color(0xffffffff),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      padding: EdgeInsets.all(18.w),
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'howToIncreaseContribution'.tr,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xff333333),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(AppRoutes.contributionPage);
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      'viewContributionDetail'.tr,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xff666666),
                                      ),
                                    ),
                                    Image.asset(
                                      'assets/images/icons/navigate.png',
                                      width: 14,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          contributeColumn(
                            'assets/images/grade_invite.png',
                            'inviteNewUser'.tr,
                            'inviteAndVerify'.tr,
                            'assets/images/grade_toInvite.png',
                            onTap: () {
                              Get.toNamed(AppRoutes.inviteCommissionsPage);
                            },
                          ),
                          SizedBox(height: 12.h),
                          contributeColumn(
                            'assets/images/grade_buy.png',
                            'getSoftwarePowerPack'.tr,
                            'frozenBTBInSoftwareHashrateContributes'.tr,
                            'assets/images/grade_toBuy.png',
                            onTap: () {
                              Get.toNamed(AppRoutes.productsPage);
                            },
                          ),
                          SizedBox(height: 12.h),
                          contributeColumn(
                            'assets/images/grade_consume.png',
                            'consumeBtb'.tr,
                            'consumedBTBFromPlatformPurchasesContributes'.tr,
                            'assets/images/grade_toView.png',
                            onTap: () {
                              Get.toNamed(AppRoutes.protocolDetailPage,
                                  arguments: {'code': 'expend_bt_intro'});
                            },
                          ),
                        ],
                      )),
                  SizedBox(height: 12.h),
                ],
              )),
        );
      }),
    );
  }

  Widget gradeColumn(
    String leading,
    String title,
    String subtitle,
    String? getValue,
    String? worthValue,
    double? value,
  ) {
    return Container(
      margin: EdgeInsets.only(top: 12.h),
      // alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      width: 320.w,
      height: 66.h,
      decoration: BoxDecoration(
        color: Color(0xffFFF9F0),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Image.asset(
            leading,
            height: 36.h,
            width: 36.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Color(0xffB67E29),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    if (user.gradeIndex.value == 0)
                      Text(
                        '$getValue/$worthValue',
                        style:
                            TextStyle(color: Color(0xffA16E20), fontSize: 12),
                      ),
                  ],
                ),
                user.gradeIndex.value == 0
                    ? Container(
                        margin: EdgeInsets.only(bottom: 6.h),
                        child: LinearProgressIndicator(
                          value: value,
                          backgroundColor: Color(0x29A16E20),
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Color(0xffA16E20)),
                        ),
                      )
                    : Text(
                        subtitle,
                        style: TextStyle(
                          color: Color(0xffA16E20),
                          fontSize: 12,
                        ),
                      ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget contributeColumn(
      String leading, String title, String subtitle, String? trailing,
      {required VoidCallback onTap}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.asset(leading, width: 40, height: 40),
      title: Text(
        title,
        style: const TextStyle(
            color: Color(0xff333333),
            fontSize: 14,
            fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: Color(0xff999999),
          fontSize: 12,
        ),
      ),
      trailing: trailing != null && trailing.isNotEmpty
          ? GestureDetector(
              onTap: onTap,
              child: Image.asset(
                trailing,
                width: 52.w,
              ),
            )
          : null,
    );
  }
}
