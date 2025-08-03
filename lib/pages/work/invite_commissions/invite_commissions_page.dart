import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'invite_commissions_logic.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InviteCommissionsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final invite = Get.find<InviteCommissionsLogic>();
  InviteCommissionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('inviteReward'.tr),
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: {'code': 'Invite'});
            },
            child: Text(
              'viewRules'.tr,
              style: TextStyle(color: Color(0xff333333)),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/invite_bg.png'),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: EasyRefresh(
            // onRefresh: () {
            //   user.getGrade();
            //   invite.refreshData();
            // },
            // onLoad: invite.getList,
            child: Content(),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Color(0xffffffff),
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        child: SafeArea(
          child: AuthButton(
            text: 'inviteFriendsToEarnBtb'.tr,
            onPressed: () {
              Get.toNamed(AppRoutes.inviteFriendPage);
            },
          ),
        ),
      ),
    );
  }
}

class Content extends StatefulWidget {
  const Content({super.key});

  @override
  State<Content> createState() => _ContentState();
}

class _ContentState extends State<Content> {
  final user = Get.find<UserLogic>();
  final logic = Get.find<InviteCommissionsLogic>();
  bool isExpanded = false;
  final Map<int, bool> _expansionStates = {};

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < logic.baseLogic.list.length; i++) {
      _expansionStates[i] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Obx(
            () => Container(
              height: 88.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xffffffff)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  inviteTile(
                    user.infoModel.value?.communityInvite ?? '',
                    'communityMemberCount'.tr,
                  ),
                  inviteTile(
                    double.parse(user.infoModel.value!.income)
                        .toStringAsFixed(2),
                    'totalEarningsBtb'.tr,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(8),
              ),
              margin: EdgeInsets.symmetric(vertical: 12.h),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      'inviteList'.tr,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(8)),
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      final list = logic.baseLogic.list;
                      return RefreshList(
                        controller: logic.baseLogic.refreshController,
                        onRefresh: logic.baseLogic.onRefresh,
                        onLoading: logic.baseLogic.onLoading,
                        child: ListView.builder(
                          // shrinkWrap: true,
                          // physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (BuildContext context, int index) {
                            final item = list[index];
                            final isExpanded = _expansionStates[index] ?? false;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _expansionStates[index] = !isExpanded;
                                });
                              },
                              behavior: HitTestBehavior.translucent,
                              child: Container(
                                padding:
                                    EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(22.w),
                                              child: Image.network(
                                                item.userInfo.avatar,
                                                height: 44.w,
                                                width: 44.h,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Positioned(
                                              bottom: 0,
                                              right: 0,
                                              child: Image.network(
                                                item.userContributionInfo
                                                    .gradeIcon,
                                                width: 20.w,
                                              ),
                                            )
                                          ],
                                        ),
                                        SizedBox(width: 12.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.userInfo.nickname,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xff333333),
                                                  fontSize: 16.w,
                                                ),
                                              ),
                                              Text(
                                                item.createdAt.toString(),
                                                style: TextStyle(
                                                    color: Color(0xff999999),
                                                    fontSize: 12.w),
                                              ),
                                            ],
                                          ),
                                        ),
                                        RotatedBox(
                                          quarterTurns: isExpanded ? 1 : 0,
                                          child: Image.asset(
                                            'assets/images/icons/navigate.png',
                                            height: 16.w,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (isExpanded) SizedBox(height: 12.h),
                                    if (isExpanded)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 12.w, vertical: 12.h),
                                        decoration: BoxDecoration(
                                          color: Color(0xfff7f7f7),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Column(
                                          children: [
                                            inviteRow(
                                              'powerPackFreeze'.tr,
                                              item.userContributionInfo.pledge
                                                  .toString(),
                                            ),
                                            SizedBox(height: 4.h),
                                            inviteRow(
                                              'communityEffectiveInviter'.tr,
                                              item.userContributionInfo.invite
                                                  .toString(),
                                            ),
                                            SizedBox(height: 4.h),
                                            inviteRow(
                                              'communityFreeze'.tr,
                                              item.userContributionInfo
                                                  .communityPledge
                                                  .toString(),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget inviteTile(
    String title,
    String subtitle,
  ) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
          ),
          SizedBox(width: 4.h),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xff999999), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget inviteRow(
    String title,
    String subtitle,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Color(0xff9E9E9E),
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(color: Color(0xff333333)),
        ),
      ],
    );
  }
}
