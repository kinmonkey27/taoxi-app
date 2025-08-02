import '../business_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/enum/data.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BusinessResultPage extends StatelessWidget {
  final logic = Get.find<BusinessLogic>();

  BusinessResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final bool isCreated = args['status'] == 'CREATED';
    final bool isUnpublished = args['status'] == 'UNPUBLISHED';
    final String buttonText = isUnpublished ? '重新申请' : '查看详情';
    void statusToPage(bool isUnpublished) {
      if (!isUnpublished) {
        logic.getInfo();
      } else {
        Get.until(
            (route) => route.settings.name == AppRoutes.businessSettlementPage);
        Get.toNamed(AppRoutes.businessApplyPage);
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('我的申请')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/invite_bg.png'),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 48.h),
              Image.asset(
                  'assets/images/business_${args['status']}.png',
                  width: 91.w),
              SizedBox(height: 25.h),
              Text(
                BusinessEnum.getResult(args['status']),
                style: TextStyle(
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600,
                  color: Color(isUnpublished ? 0xffF44850 : 0xff333333),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                '${isCreated ? '提交时间' : '审核时间'}：${args['time']}',
                style: TextStyle(
                  fontSize: 14.w,
                  color: const Color(0xff999999),
                ),
              ),
              Text(
                '${isUnpublished ? '已退还BTB' : '已支付BTB'}：${args['num']}',
                style: TextStyle(
                  fontSize: 14.w,
                  color: const Color(0xff999999),
                ),
              ),
              SizedBox(height: 50.h),
              if (!isCreated)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 100.w),
                  child: AuthButton(
                    text: buttonText,
                    onPressed: () => statusToPage(isUnpublished),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
