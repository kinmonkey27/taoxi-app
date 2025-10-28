import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/mine/order/order_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class OrderDetailPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<OrderLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  OrderDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text('待收货'.tr)),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/team_bg.png'),
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(10.w),
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/icons/location.png',
                          width: 16.w,
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          '滨江彭于晏'.tr,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16.w,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          '18616722737',
                          style: TextStyle(fontSize: 14.w),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Container(
                      padding: EdgeInsets.only(left: 28.w),
                      child: Text(
                        '浙江省杭州市滨江区西兴街道官河社区玲珑府浙江省杭州市滨江区西兴街道官河社区玲珑府',
                        style: TextStyle(fontSize: 14.w, color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 68.h,
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.asset(
                              'assets/images/task_bg.png',
                              width: 68.w,
                              height: 68.h,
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
                                  style: TextStyle(fontSize: 15.w),
                                ),
                                Text(
                                  '抽纸4包装',
                                  style: TextStyle(
                                      fontSize: 14.w, color: Colors.grey),
                                ),
                                const Spacer(),
                                Row(
                                  children: [
                                    Text(
                                      '¥12.9',
                                      style: TextStyle(fontSize: 14.w),
                                    ),
                                    const Spacer(),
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
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('订单编号：'.tr),
                        Spacer(),
                        Text('E6530566695114523564'),
                        SizedBox(width: 4.w),
                        copyText('E6530566695114523564'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('订单交易号：'.tr),
                        Spacer(),
                        Text('473939722837483'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('创建时间：'.tr),
                        Spacer(),
                        Text('2020-09-09 14:32:22'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('关闭时间：'.tr),
                        Spacer(),
                        Text('2020-09-09 14:32:22'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('配送方式：'.tr),
                        Spacer(),
                        Text('物流配送-极兔物流'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('物流单号：'.tr),
                        Spacer(),
                        Text('E6530566695114523564'),
                        SizedBox(width: 4.w),
                        copyText('E6530566695114523564'),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('商品金额：'.tr),
                        Spacer(),
                        Text('¥34.9'),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text('奖励喜豆：'.tr),
                        Spacer(),
                        Text('199.8喜豆'),
                      ],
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

  Widget copyText(text) {
    return GestureDetector(
      onTap: () => copy(text),
      child: Image.asset('assets/images/icons/copy.png', width: 28.w),
    );
  }
}
