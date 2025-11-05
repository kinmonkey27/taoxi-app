import 'package:boss_im/pages/mine/goods_points/goods_points_logic.dart';
import '../order_points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderPointsResultPage extends StatelessWidget {
  final logic = Get.find<OrderPointsLogic>();
  final goods = Get.find<GoodsPointsLogic>();
  OrderPointsResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('下单成功'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/page_bg.png'),
            alignment: Alignment.topCenter,
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xffffffff),
              Color(0xfff5f5f5),
            ],
            stops: [0.2, 1],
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
                        onPressed: () =>
                            Get.until((route) => Get.currentRoute == '/home'),
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: ConfirmButton(
                        isPadding: false,
                        text: '查看订单',
                        onPressed: () {
                          Get.until((route) => Get.currentRoute == '/home');
                          Get.toNamed(AppRoutes.orderPointsResultPage);
                        },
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
              productList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget productList() {
    return Obx(
      () {
        final list = goods.baseLogic.list;
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.h,
            mainAxisSpacing: 10.w,
            childAspectRatio: 173 / 245,
          ),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.all(10.w),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return InkWell(
              onTap: () => logic.getDetail(item.uuid),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                clipBehavior: Clip.hardEdge,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      item.goodThumb,
                      height: 172.h,
                      width: 172.w,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        item.goodName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        SizedBox(width: 10.w),
                        Text(
                          '${item.goodPrice}',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.w,
                            fontWeight: FontWeight.w500,
                            letterSpacing: .1,
                          ),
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
                        SizedBox(width: 10.w),
                      ],
                    ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
