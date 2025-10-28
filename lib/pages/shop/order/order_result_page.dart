import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/shop/order/order_create_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class OrderResultPage extends StatelessWidget {
  // final user = Get.find<UserLogic>();
  final logic = Get.find<OrderCreateLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  OrderResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('下单成功'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/page_bg.png'),
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: ListView(
            children: [
              SizedBox(height: 24.h),
              Image.asset('assets/images/order_result.png', height: 90.h),
              Text(
                '支付成功',
                style: TextStyle(fontSize: 16.w),
                textAlign: TextAlign.center,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 44.w, vertical: 15.h),
                child: Row(
                  children: [
                    Expanded(
                      child: ConfirmButton(
                        color: Colors.grey[300],
                        isPadding: false,
                        text: '完成',
                        onPressed: logic.goResult,
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: ConfirmButton(
                        isPadding: false,
                        text: '查看订单',
                        onPressed: logic.goResult,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '这些商品也不错，推荐看一看～',
                style: TextStyle(color: Colors.grey[600], fontSize: 13.w),
                textAlign: TextAlign.center,
              ),
              list(),
            ],
          ),
        ),
      ),
    );
  }

  Widget list() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.h,
        mainAxisSpacing: 10.w,
        childAspectRatio: 173 / 282,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(10.w),
      itemCount: 9,
      itemBuilder: (context, index) {
        // final item = list[index];
        return InkWell(
          onTap: () => Get.toNamed(AppRoutes.shopDetailPage),
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xffFAFAFA),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Image.asset(
                      'assets/images/points_banner.png',
                      width: 172.w,
                      height: 172.h,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      right: 8.w,
                      bottom: 8.h,
                      child: Container(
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
                    )
                  ],
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  child: Text(
                    '意大利香橙夜销魂烤',
                    style: TextStyle(fontWeight: FontWeight.w600),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Spacer(),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: Color(0xffFFEFEC),
                    borderRadius: BorderRadius.circular(2.r),
                    border: Border.all(
                      color: Color(0x40EE0000),
                      width: .5.w, // 边框宽度
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 2.h),
                        decoration: BoxDecoration(
                            color: Color(0xffFA2C18),
                            borderRadius: BorderRadius.circular(2.r)),
                        child: Text(
                          '奖励',
                          style: TextStyle(
                            fontSize: 9.w,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Text(
                          '17喜豆',
                          style: TextStyle(
                            fontSize: 9.w,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffFA2C18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline, // 基线对齐！
                  textBaseline: TextBaseline.alphabetic, // 必须要有，否则报错
                  children: [
                    SizedBox(width: 10.w),
                    Text(
                      '¥',
                      style: TextStyle(
                        color: Color(0xffFA2C18),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '5699.0',
                      style: TextStyle(
                        fontSize: 20.w,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffFA2C18),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '¥3999.0',
                      style: TextStyle(
                        fontSize: 12.w,
                        color: Color(0xff9E9E9E),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
