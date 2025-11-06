import '../goods_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderResultPage extends StatelessWidget {
  OrderResultPage({super.key});
  final logic = Get.find<GoodsLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('shop.orderSuccess'.tr),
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
                'shop.orderSuccess'.tr,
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
                        text: 'shop.done'.tr,
                        onPressed: () =>
                            Get.until((route) => Get.currentRoute == '/home'),
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: ConfirmButton(
                        isPadding: false,
                        text: 'shop.viewOrder'.tr,
                        onPressed: () {
                          Get.until((route) => Get.currentRoute == '/home');
                          Get.toNamed(AppRoutes.orderPage);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'shop.recommend'.tr,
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
        final list = logic.baseLogic.list;
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.h,
            mainAxisSpacing: 10.w,
            childAspectRatio: 173 / 282,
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
                      width: double.infinity,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        item.goodName,
                        style: TextStyle(fontWeight: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Spacer(),
                    Row(
                      children: [
                        SizedBox(width: 10.w),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffFFEFEC),
                            borderRadius: BorderRadius.circular(2.r),
                            border: Border.all(
                              color: Color(0x40EE0000),
                              width: .5.w,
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
                                  'shop.reward'.tr,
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
                                  '${item.givePoint} ${'shop.points'.tr}',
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
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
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
                          '${item.goodPrice}',
                          style: TextStyle(
                            fontSize: 20.w,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffFA2C18),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '¥${item.linePrice}',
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
      },
    );
  }
}
