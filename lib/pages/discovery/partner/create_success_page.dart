import 'package:boss_im/components/button.dart';
import 'package:boss_im/routes/app_pages.dart';

import 'partner_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateSuccessPage extends StatelessWidget {
  final partner = Get.find<PartnerLogic>();

  CreateSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('发圈'),
      ),
      body: Column(
        children: [
          SizedBox(height: 24.h),
          Image.asset(
            'assets/images/icons/result_yes.png',
            width: 140.w,
            height: 140.h,
          ),
          Text(
            '提交成功',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 12.h),
          Text(
            '审核中，请耐心等待',
            style: TextStyle(color: Color(0xff999999)),
          ),
          SizedBox(height: 40.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 36.w),
            child: AuthButton(
                text: '查看详情',
                onPressed: () async {
                  Get.until(
                      (route) => route.settings.name == AppRoutes.partnerPage);
                  Get.toNamed(AppRoutes.partnerPage);
                  partner.circleType.value = 'self';
                  await partner.baseLogic.onRefresh();
                }),
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            onTap: () {
              Get.until(
                  (route) => route.settings.name == AppRoutes.partnerPage);
              Get.toNamed(AppRoutes.partnerCreatePage);
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 36.w),
              height: 44.h,
              decoration: BoxDecoration(
                color: Color(0x70cccccc),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '继续发布',
                  style: TextStyle(
                      fontSize: 16,
                      color: Color(0xff333333),
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
