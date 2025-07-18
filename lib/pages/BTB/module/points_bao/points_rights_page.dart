import 'package:boss_im/components/null_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'points_bao_logic.dart';

class PointsRightsPage extends StatelessWidget {
  final alive = Get.find<PointsBaoLogic>();
  PointsRightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('PointsPageKey'), // 固定 key
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          alive.getInfo();
          alive.refreshData();
          alive.getBalance();
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text('flexibleEarnings'.tr),
        ),
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/points_rights_bg.png'),
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.topCenter,
                ),
              ),
              child: SafeArea(
                child: Obx(
                  () => Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 20.h),
                          height: 235.h,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/points_rights_bg01.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'pointsDeposited'.tr,
                                style: TextStyle(
                                  color: Color(0xff1E242E),
                                  fontSize: 12.w,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                alive.aliveInfoModel.value?.aliveNum ?? '0',
                                style: TextStyle(
                                  color: Color(0xff1E242E),
                                  fontSize: 28.w,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'benefitsIssued'.tr,
                                          style: TextStyle(
                                            color: Color(0x601E242E),
                                            fontSize: 12.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(height: 6.h),
                                        Text(
                                          alive.aliveInfoModel.value?.addNum ??
                                              '0',
                                          style: TextStyle(
                                            color: Color(0xff1E242E),
                                            fontSize: 19.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 40.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'annualBenefitsReference'.tr,
                                          style: TextStyle(
                                            color: Color(0x601E242E),
                                            fontSize: 12.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(height: 6.h),
                                        Text(
                                          alive.aliveInfoModel.value?.rate ??
                                              '20%',
                                          style: TextStyle(
                                            color: Color(0xff1E242E),
                                            fontSize: 19.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      alive.type.value = 0;
                                      Get.toNamed(AppRoutes.pointsBaoTradePage);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: 145.w,
                                      height: 43.h,
                                      decoration: BoxDecoration(
                                        color: Color(0x1000A6FF),
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                      ),
                                      child: Text(
                                        'transferOut'.tr,
                                        style: TextStyle(
                                          color: Color(0xff2455FF),
                                          fontSize: 16.w,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  GestureDetector(
                                    onTap: () {
                                      alive.type.value = 1;
                                      Get.toNamed(AppRoutes.pointsBaoTradePage);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      width: 145.w,
                                      height: 43.h,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            colors: [
                                              Color(0xff1081FF),
                                              Color(0xff1F61FF),
                                            ]),
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                      ),
                                      child: Text(
                                        'deposit'.tr,
                                        style: TextStyle(
                                          color: Color(0xffffffff),
                                          fontSize: 16.w,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        ListTile(
                          tileColor: Color(0xffffffff),
                          title: Text(
                            'earningsRecord'.tr,
                            style: TextStyle(
                              fontSize: 16.w,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff333333),
                            ),
                          ),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                            top: Radius.circular(15.r),
                          )),
                        ),
                        Obx(
                          () => Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.circular(15.r),
                                ),
                              ),
                              child: alive.list.isEmpty
                                  ? const NullPage()
                                  : EasyRefresh(
                                      onRefresh: alive.refreshData,
                                      onLoad: alive.getList,
                                      child: ListView.builder(
                                        itemCount: alive.list.length,
                                        itemBuilder: (context, index) {
                                          final item = alive.list[index];
                                          return Padding(
                                            padding: EdgeInsets.fromLTRB(
                                                16.w, 4.h, 16.w, 12.h),
                                            child: Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item.title,
                                                      style: TextStyle(
                                                          fontSize: 14.w),
                                                    ),
                                                    SizedBox(height: 4.h),
                                                    Text(
                                                      item.createdAt,
                                                      style: TextStyle(
                                                        fontSize: 12.w,
                                                        color:
                                                            Color(0xff999999),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Spacer(),
                                                Text(
                                                  item.addNum,
                                                  style: TextStyle(
                                                      fontSize: 16.w,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 60.h,
              right: 16.w,
              child: Image.asset('assets/images/points_rights_bg02.png',
                  width: 120.w),
            )
          ],
        ),
      ),
    );
  }
}
