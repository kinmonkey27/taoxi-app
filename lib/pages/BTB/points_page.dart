import 'package:boss_im/enum/data.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/BTB/points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import '../../components/authDialog.dart';
import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

class PointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final points = Get.find<PointsLogic>();
  PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('Key'), // 固定 key
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          points.type.value = 'all';
          points.refreshData();
          user.getGrade();
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text('BTB'),
        ),
        body: Obx(
          () => Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/invite_bg.png'),
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
            child: SafeArea(
              child: EasyRefresh(
                onRefresh: () {
                  user.getGrade();
                  points.refreshData();
                },
                child: ListView(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  children: [
                    AspectRatio(
                      aspectRatio: 345 / 200,
                      child: Container(
                        padding: EdgeInsets.fromLTRB(36.w, 20.h, 36.w, 0),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/BTB_bg.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'BTB账户余额',
                                  style: TextStyle(
                                      color: Color(0xffffffff), fontSize: 13.w),
                                ),
                                Text(
                                  user.infoModel.value?.valueOrg.total
                                          .toString() ??
                                      '0',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 28.w,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xffffffff),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 18.h),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '待结算',
                                        style: TextStyle(
                                            color: Color(0xffffffff),
                                            fontSize: 12.w),
                                      ),
                                      Text(
                                        formatNumber(
                                          user.infoModel.value?.valueOrg.freeze
                                                  .toString() ??
                                              '0',
                                        ),
                                        style: TextStyle(
                                          color: Color(0xffffffff),
                                          fontSize: 19.w,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(left: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '可用',
                                          style: TextStyle(
                                              color: Color(0xffffffff),
                                              fontSize: 12.w),
                                        ),
                                        Text(
                                          formatNumber(
                                            user.infoModel.value?.valueOrg
                                                    .balance
                                                    .toString() ??
                                                '0',
                                          ),
                                          style: TextStyle(
                                            color: Color(0xffffffff),
                                            fontSize: 19.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Spacer(),
                            Row(
                              children: [
                                Expanded(
                                  child: pointsButton(
                                    'assets/images/icons/BTB_trade.png',
                                    '互转',
                                    onTap: () {
                                      if (user.userModel.value!.idAuthStatus ==
                                          0) {
                                        authDialog();
                                      } else {
                                        Get.toNamed(AppRoutes.pointsTradePage);
                                      }
                                    },
                                  ),
                                ),
                                Container(
                                    width: .5,
                                    color: Color(0xffDFDFDF),
                                    height: 20),
                                Expanded(
                                  child: pointsButton(
                                    'assets/images/icons/BTB_code.png',
                                    'BTB收取码',
                                    onTap: () {
                                      Get.toNamed(AppRoutes.pointsPaymentPage);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    GridView.count(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 168 / 69,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (user.userModel.value?.idAuthStatus == 0) {
                              authDialog();
                            } else {
                              Get.toNamed(AppRoutes.btTaskPage);
                            }
                          },
                          child: Image.asset(
                            'assets/images/BTB_task.png',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            user.index.value = 0;
                            Get.toNamed(AppRoutes.productsPage);
                          },
                          child: Image.asset(
                            'assets/images/BTB_value.png',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (user.userModel.value?.idAuthStatus == 0) {
                              authDialog();
                            } else {
                              Get.toNamed(AppRoutes.pointsRightsPage);
                            }
                          },
                          child: Image.asset(
                            'assets/images/BTB_grow.png',
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.pointsRecordPage);
                      },
                      behavior: HitTestBehavior.translucent,
                      child: Container(
                          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                          decoration: BoxDecoration(
                            color: Color(0xffffffff),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '余额变动记录',
                                    style: TextStyle(
                                      fontSize: 16.w,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                  Spacer(),
                                  Text(
                                    '全部',
                                    style: TextStyle(
                                      fontSize: 14.w,
                                      color: Color(0xff999999),
                                    ),
                                  ),
                                  Image.asset(
                                    'assets/images/icons/navigate.png',
                                    width: 14.w,
                                  ),
                                ],
                              ),
                              ListView.builder(
                                itemExtent: 56,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: points.list.length,
                                itemBuilder: (context, index) {
                                  final item = points.list[index];
                                  return ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    title: Row(
                                      children: [
                                        Text(
                                          PointsTypeEnum.getLabel(
                                              item.changeType),
                                          style: TextStyle(fontSize: 14.w),
                                        ),
                                        if (item.changeType == 'aliveOutDo')
                                          Tooltip(
                                            message:
                                                '转出申请提交后，当天晚上0点起转出积分将恢复为可用状态，您的贡献值将同步更新',
                                            child: Icon(
                                              Icons.info,
                                              color: Color(0xff000000),
                                              size: 15.w,
                                            ),
                                            padding: EdgeInsets.all(12.w),
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 80.w),
                                            decoration: BoxDecoration(
                                              color: Color(0x99000000),
                                              borderRadius:
                                                  BorderRadius.circular(6.w),
                                            ),
                                            triggerMode: TooltipTriggerMode.tap,
                                          ),
                                      ],
                                    ),
                                    subtitle: Text(
                                      item.createdAt,
                                      style: TextStyle(
                                        fontSize: 12.w,
                                        color: Color(0xff999999),
                                      ),
                                    ),
                                    trailing: Text(
                                      item.balanceChange,
                                      style: TextStyle(fontSize: 16.w),
                                    ),
                                  );
                                },
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget pointsButton(String img, String title, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: SizedBox(
        height: 44.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(img, width: 20),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Color(0xff3F6DE9),
                fontSize: 15.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
