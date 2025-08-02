import 'package:boss_im/components/button.dart';
import 'package:boss_im/routes/app_pages.dart';
import '../business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BusinessSettlementPage extends StatelessWidget {
  final logic = Get.find<BusinessLogic>();
  BusinessSettlementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        actions: [
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.businessMinePage),
            child: Image.asset(
              'assets/images/icons/business_mine.png',
              width: 25.w,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Obx(
          () => Image.network(
            logic.settlementModel.value!.image,
            width: double.infinity,
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 30.h),
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffDFDFDF),
              spreadRadius: .2.h,
            ),
          ],
        ),
        child: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AuthButton(
                fontSize: 15.w,
                text:
                    '立即支付 ${logic.settlementModel.value!.discountPledge}BTB/年',
                onPressed: () async {
                  Get.toNamed(AppRoutes.businessApplyPage);
                },
              ),
              if (logic.settlementModel.value?.pledge != 0)
                Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Text(
                        '标准价：${logic.settlementModel.value?.pledge}BTB/年',
                        style:
                            TextStyle(color: Color(0xffCCCCCC), fontSize: 15.w),
                      ),
                    ),
                    Positioned(
                      top: 20.w,
                      left: 0,
                      right: 0,
                      child: Container(height: 1, color: Color(0xffCCCCCC)),
                    ),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}
