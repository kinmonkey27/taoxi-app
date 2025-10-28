import 'package:boss_im/getX/user_logic.dart';
import 'shop_points_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ShopPointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<ShopPointsLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  ShopPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('喜豆商城'.tr),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/task_bg.png'),
          ),
        ),
        child: SmartRefresher(
          controller: refreshController,
          onRefresh: () {
            user.getGrade();
            refreshController.refreshCompleted();
          },
          header: const WaterDropHeader(complete: Text('刷新成功')),
          child: ListView(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 44.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    Text(
                      '我的喜豆'.tr,
                      style: TextStyle(
                        color: Color(0xff333333),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Obx(
                          () => Text(
                            double.parse(user.infoModel.value!.valueOrg.total)
                                .toStringAsFixed(2),
                            style: TextStyle(
                                fontSize: 32.w, fontWeight: FontWeight.w500),
                          ),
                        ),
                        Image.asset(
                          'assets/images/icons/points.png',
                          width: 44.w,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              list(),
            ],
          ),
        ),
      ),
    );
  }

  Widget list() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: Color(0xfff5f5f5).withOpacity(.8),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.h,
          mainAxisSpacing: 10.w,
          childAspectRatio: 172 / 245,
        ),
        padding: EdgeInsets.fromLTRB(0, 4.h, 0, 4.h),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 9,
        itemBuilder: (context, index) {
          // final item = list[index];
          return InkWell(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/points_banner.png',
                    width: 128.w,
                    height: 128.h,
                    fit: BoxFit.cover,
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(.4),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 3.h),
                        child: Text(
                          '131131人参与',
                          style: TextStyle(fontSize: 9.w, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    '意大利香橙夜销魂烤备份',
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Text(
                        '35',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 20.w, fontWeight: FontWeight.w500),
                      ),
                      Image.asset(
                        'assets/images/icons/points.png',
                        width: 26.w,
                      ),
                      Spacer(),
                      Container(
                        alignment: Alignment.center,
                        width: 70.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: Color(0xffFFCD01),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          '立即兑换',
                          style: TextStyle(
                              fontSize: 12.w, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
