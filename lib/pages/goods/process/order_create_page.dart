import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderCreatePage extends StatelessWidget {
  final logic = Get.find<GoodsLogic>();
  OrderCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('shop.confirmOrder'.tr)),
      body: ListView(
        padding: EdgeInsets.all(10.w),
        children: [
          address(),
          SizedBox(height: 10.h),
          goodsInfo(),
          Container(
            padding: EdgeInsets.all(10.w),
            child: Text(
              select('payment'),
              style: TextStyle(fontSize: 12.w, color: Colors.grey[700]),
            ),
          ),
          pay(),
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
                      'shop.addAddress'.tr,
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
                              '¥${logic.goodsModel.value!.goodPrice}',
                              style: TextStyle(fontWeight: FontWeight.w500),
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
                  'shop.deliveryMethod'.tr,
                  style: TextStyle(color: Colors.grey),
                ),
                Spacer(),
                Text('shop.logistics'.tr),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  'shop.buyerNote'.tr,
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
                      hintText: 'shop.buyerNoteContent'.tr,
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
                  'shop.totalItems'.tr,
                  style: TextStyle(fontSize: 12.w),
                ),
                Text(
                  '¥${logic.goodsModel.value!.goodPrice}',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget pay() {
    return Obx(
      () => Container(
        padding: EdgeInsets.all(15.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          children: List.generate(
            logic.payList.length,
            (index) {
              final item = logic.payList[index];
              final isSelected = logic.payType.value == item['value'];
              return Column(
                children: [
                  InkWell(
                    // onTap: () => logic.payType.value = item['value']!,
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/icons/${item['icon']}.png',
                          width: 18.w,
                        ),
                        SizedBox(width: 10.w),
                        Text(item['name']!),
                        Spacer(),
                        Image.asset(
                          'assets/images/icons/${isSelected ? 'check_order_true' : 'check_false'}.png',
                          width: 16.w,
                        ),
                      ],
                    ),
                  ),
                  if (index < logic.payList.length - 1)
                    Divider(
                      thickness: .5.h,
                      color: Colors.grey[200],
                      height: 32.h,
                      indent: 28.w,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget bottomNavigation() {
    return Container(
      color: Colors.white,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Row(
            children: [
              Text(
                'shop.amountDue'.tr,
                style: TextStyle(fontSize: 12.w),
              ),
              Text(
                '¥${logic.goodsModel.value!.goodPrice}',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20.w),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 140.w,
            child: ConfirmButton(
              padding: 10.h,
              text: 'shop.submitNow'.tr,
              onPressed: logic.create,
            ),
          )
        ],
      ),
    );
  }
}
