import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/mine/task/task_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class TaskPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<TaskLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('btbTaskCenter'.tr),
        actions: [
          Icon(
            Icons.lightbulb_outline_rounded,
            size: 14.w,
          ),
          Text('规则'),
          SizedBox(width: 16.w),
        ],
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
            // user.getGrade();
            refreshController.refreshCompleted();
          },
          header: const WaterDropHeader(complete: Text('刷新成功')),
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 44.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                            user.userModel.value!.value.balance.toString(),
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Column(
                  children: [
                    // SizedBox(height: 15.h),
                    // task(
                    //   'assets/images/icons/task_01.png',
                    //   '看广告赚喜豆',
                    //   '单日最高赚2.5万 已完成（0/10）',
                    //   '去观看',
                    //   '/home_page',
                    // ),
                    SizedBox(height: 15.h),
                    task(
                      'assets/images/icons/task_02.png',
                      '购买商品',
                      '下单并确认收货后，可获得喜豆奖励',
                      '去下单',
                      AppRoutes.goodsPage,
                    ),
                    SizedBox(height: 15.h),
                    task(
                      'assets/images/icons/task_03.png',
                      '邀请好友赚喜豆',
                      '好友购物后，可获得喜豆奖励',
                      '去邀请',
                      AppRoutes.invitePage,
                    ),
                    SizedBox(height: 15.h),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget task(icon, title, desc, btn, page) {
    return InkWell(
      onTap: () => Get.toNamed(page),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: Image.asset(icon, width: 48.w),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w600),
                ),
                Text(
                  desc,
                  style: TextStyle(fontSize: 12.w, color: Colors.grey),
                ),
              ],
            ),
          ),
          // SizedBox(width: 10.w),
          Container(
            alignment: Alignment.center,
            width: 60.w,
            height: 24.h,
            decoration: BoxDecoration(
                color: Color(0xffFFCD01),
                borderRadius: BorderRadius.circular(12.r)),
            child: Text(
              btn,
              style: TextStyle(fontSize: 12.w, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
