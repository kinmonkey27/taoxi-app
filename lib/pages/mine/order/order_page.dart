import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/mine/order/order_logic.dart';
import 'package:boss_im/pages/mine/task/task_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class OrderPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<OrderLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 3,
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/page_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text('订单列表'.tr),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(46.h),
            child: Container(
              padding: EdgeInsets.only(bottom: 8.h),
              child: TabBar(
                splashFactory: NoSplash.splashFactory,
                dividerHeight: 0,
                indicatorColor: Colors.transparent,
                labelStyle:
                    TextStyle(fontSize: 15.w, fontWeight: FontWeight.w600),
                unselectedLabelStyle: TextStyle(fontSize: 15.w),
                labelColor: const Color(0xff333333),
                tabs: const <Widget>[
                  Text("全部"),
                  Text("待发货"),
                  Text("待收货"),
                  Text("已完成"),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            list(),
            list(),
            list(),
            list(),
          ],
        ),
      ),
    );
  }

  Widget list() {
    return ListView.separated(
      padding: EdgeInsets.all(10.w),
      itemCount: 3,
      separatorBuilder: (context, index) => SizedBox(height: 10.h),
      itemBuilder: (BuildContext context, int index) {
        // final item = list[index];
        return InkWell(
          onTap: () => Get.toNamed(AppRoutes.orderDetailPage),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '2025.10.30',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 16.w, fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Text(
                      '待发货',
                      style: TextStyle(fontSize: 15.w, color: Colors.grey),
                    ),
                  ],
                ),
                SizedBox(height: 22.h),
                SizedBox(
                  height: 86.h,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.asset(
                          'assets/images/task_bg.png',
                          width: 86.w,
                          height: 86.h,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '明治(Meiji)小熊草莓夹心饼干',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14.w),
                            ),
                            SizedBox(height: 26.h),
                            Row(
                              children: [
                                Text(
                                  '¥12.9',
                                  style: TextStyle(fontSize: 14.w),
                                ),
                                Spacer(),
                                Text(
                                  'x 2',
                                  style: TextStyle(
                                      fontSize: 14.w,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '应付总额 ¥',
                      style: TextStyle(
                          fontSize: 13.w, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '70.80',
                      style: TextStyle(
                          fontSize: 20.w, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
