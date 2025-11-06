import '../goods_points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderPointsCreatePage extends StatelessWidget {
  final logic = Get.find<GoodsPointsLogic>();
  OrderPointsCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('确认订单'.tr)),
      body: ListView(
        padding: EdgeInsets.all(10.w),
        children: [
          address(),
          SizedBox(height: 10.h),
          goodsInfo(),
        ],
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }

  Widget address() {
    return Obx(
      () => GestureDetector(
        onTap: () async {
          final data = await Get.toNamed(AppRoutes.addressPage,
              arguments: {'type': 'order'});
          if (data != null) {
            logic.addressModel.value = data;
          }
        },
        child: logic.addressModel.value == null
            ? Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 30.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/icons/location.png',
                      width: 16.w,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      '添加收货地址',
                      style: TextStyle(
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.chevron_right)
                  ],
                ),
              )
            : Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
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
                          logic.addressModel.value!.name,
                          style: TextStyle(
                            fontSize: 16.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(logic.addressModel.value!.mobile),
                        Spacer(),
                        Icon(Icons.chevron_right)
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Container(
                      padding: EdgeInsets.only(left: 28.w),
                      child: Text(logic.addressModel.value!.address),
                    )
                  ],
                ),
              ),
      ),
    );
  }

  Widget goodsInfo() {
    return Obx(
      () => Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 80.h,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      logic.goodsModel.value!.goodThumb,
                      width: 80.w,
                      height: 80.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${logic.goodsModel.value!.goodName}',
                          style: TextStyle(
                            fontSize: 15.w,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                        Spacer(),
                        Row(
                          children: [
                            Text(
                              '${logic.goodsModel.value!.goodPrice}',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            Image.asset(
                              'assets/images/icons/points.png',
                              width: 26.w,
                            ),
                            Spacer(),
                            Text(
                              'x 1',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Row(
              children: [
                Text(
                  '配送方式'.tr,
                  style: TextStyle(color: Colors.grey),
                ),
                Spacer(),
                Text('物流配送'.tr),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  '买家留言'.tr,
                  style: TextStyle(color: Colors.grey),
                ),
                Expanded(
                  child: TextField(
                    controller: logic.desc,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24.r),
                        borderSide: BorderSide.none,
                      ),
                      hintText: '请填写您的备注',
                      hintStyle: TextStyle(fontSize: 14.w, color: Colors.grey),
                      isDense: true,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            DividerLine(padding: 0),
            SizedBox(height: 15.h),
            Row(
              children: [
                Spacer(),
                Text(
                  '共计1件 合计：'.tr,
                  style: TextStyle(fontSize: 12.w),
                ),
                Text(
                  '${logic.goodsModel.value!.goodPrice}',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                Image.asset(
                  'assets/images/icons/points.png',
                  width: 26.w,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomNavigation() {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 36.h),
      color: Colors.white,
      child: Row(
        children: [
          Text(
            '应付：'.tr,
            style: TextStyle(fontSize: 12.w),
          ),
          Text(
            '${logic.goodsModel.value!.goodPrice}',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 19.w),
          ),
          Image.asset(
            'assets/images/icons/points.png',
            width: 26.w,
          ),
          const Spacer(),
          SizedBox(
            width: 100.w,
            child: ConfirmButton(
              isPadding: false,
              padding: 6.h,
              text: '立即提交'.tr,
              onPressed: logic.create,
            ),
          )
        ],
      ),
    );
  }
}
