import 'shop_detail_logic.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ShopDetailPage extends StatelessWidget {
  // final user = Get.find<UserLogic>();
  final logic = Get.find<ShopDetailLogic>();
  ShopDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: Text('商品详情'),
      ),
      body: ListView(
        children: [
          Stack(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                height: 510.h,
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.all(10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 360.h),
                    Text(
                      '¥5699.0',
                      style: TextStyle(
                        fontSize: 20.w,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffFF353E),
                      ),
                    ),
                    Text(
                      '吹风机 Dyso戴森(Dyson)新一吹风机 Dyso戴森(Dyson)新一代吹风机 Dyso戴森(Dyson)新一代吹风机 Dyso',
                      style: TextStyle(
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Text(
                          '快递：包邮',
                          style: TextStyle(fontSize: 13.w, color: Colors.grey),
                        ),
                        const Spacer(),
                        Text(
                          '销量：13131',
                          style: TextStyle(fontSize: 13.w, color: Colors.grey),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Positioned(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    'assets/images/shop_bg.png',
                    fit: BoxFit.cover,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 10.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 10.w),
            decoration: BoxDecoration(
              color: Color(0xffffffff),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(15.w),
                  child: Text(
                    '商品详情',
                    style: TextStyle(
                      fontSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Image.asset(
                  'assets/images/shop_bg.png',
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }

  Widget bottomNavigation() {
    return Material(
      elevation: 16,
      child: ConfirmButton(
        text: '立即购买'.tr,
        onPressed: logic.goBuy,
      ),
    );
  }
}
