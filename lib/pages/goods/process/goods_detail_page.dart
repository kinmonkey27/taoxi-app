import '../goods_logic.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GoodsDetailPage extends StatelessWidget {
  final logic = Get.find<GoodsLogic>();
  GoodsDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('shop.productDetail'.tr),
      ),
      body: ListView(
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: ListView.builder(
                  itemCount: logic.goodsModel.value!.goodImgs.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (BuildContext context, int index) {
                    return Image.network(
                      logic.goodsModel.value!.goodImgs[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 36.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x00f5f5f5), Color(0xfff5f5f5)],
                    ),
                  ),
                ),
              )
            ],
          ),
          Transform.translate(
            offset: Offset(0, -36.h),
            child: Container(
              padding: EdgeInsets.all(10.w),
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¥${logic.goodsModel.value!.goodPrice}',
                    style: TextStyle(
                      fontSize: 20.w,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffFF353E),
                    ),
                  ),
                  Text(
                    '${logic.goodsModel.value!.goodName}',
                    style: TextStyle(
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Text(
                        '${'shop.express'.tr} ${'shop.freeShipping'.tr}',
                        style: TextStyle(fontSize: 13.w, color: Colors.grey),
                      ),
                      const Spacer(),
                      Text(
                        '${'shop.sales'.tr}  ${logic.goodsModel.value!.sellNum}',
                        style: TextStyle(fontSize: 13.w, color: Colors.grey),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Transform.translate(
            offset: Offset(0, -36.h),
            child: Container(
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
                      'shop.productDetail'.tr,
                      style: TextStyle(
                          fontSize: 15.w, fontWeight: FontWeight.w600),
                    ),
                  ),
                  ListView.builder(
                    itemCount: logic.goodsModel.value!.content.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Image.network(
                        logic.goodsModel.value!.content[index],
                        fit: BoxFit.cover,
                      );
                    },
                  )
                ],
              ),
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
        text: 'shop.buyNow'.tr,
        onPressed: logic.goBuy,
      ),
    );
  }
}
