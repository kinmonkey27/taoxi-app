import 'package:boss_im/components/authDialog.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/pay.dart';
import 'package:boss_im/getX/user_logic.dart';
import '../products_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MarketDetailPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final products = Get.find<ProductsLogic>();

  MarketDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('productDetails'.tr),
      ),
      body: Obx(
        () => products.productsModel.value != null
            ? ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.network(
                              products.productsModel.value?.thumb ?? '',
                              width: 72.w,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(products.productsModel.value!.title),
                                  SizedBox(height: 12.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      settingsColumn(
                                        formatNumber(products
                                                .productsModel.value?.totalNum
                                                .toString() ??
                                            '0'),
                                        'totalUnlocked'.tr,
                                      ),
                                      Spacer(),
                                      settingsColumn(
                                        'days'.trArgs([
                                          products.productsModel.value
                                                  ?.freezeDays
                                                  .toString() ??
                                              '0'
                                        ]),
                                        'validPeriod'.tr,
                                      ),
                                      Spacer(),
                                      settingsColumn(
                                        formatNumber(products.productsModel
                                                .value?.freezeOrgLimit
                                                .toString() ??
                                            '0'),
                                        'holdingLimit'.tr,
                                      ),
                                      Spacer(),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),
                  if (products.productsModel.value!.desc.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: Color(0xffffffff),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: HtmlWidget(products.productsModel.value!.desc),
                    )
                ],
              )
            : const Center(child: CircularProgressIndicator()),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 30.h),
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffDFDFDF),
              spreadRadius: .2.h,
            ),
          ],
        ),
        child: AuthButton(
          text: 'authorizeNow'.tr,
          onPressed: () async {
            if (user.userModel.value!.securePwdIsSeted == 0) {
              paySettingsDialog();
            } else {
              user.payType.value = 2;
              showPayDialog();
            }
          },
        ),
      ),
    );
  }

  Widget settingsColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xff333333),
              fontSize: 14),
        ),
        Text(
          label,
          style: TextStyle(color: Color(0xff999999), fontSize: 11),
        ),
      ],
    );
  }
}
