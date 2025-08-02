import 'package:boss_im/components/button.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PointsPaymentPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  PointsPaymentPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('收款码'),
      ),
      body: Container(
        height: 460.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          image: const DecorationImage(
              image:
                  AssetImage('assets/images/payment_code.png'),
              fit: BoxFit.fitHeight),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
              child: const Text(
                'BTB收款码',
                style: TextStyle(color: Color(0xff999999)),
              ),
            ),
            Container(
              padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 44.w, vertical: 12.h),
              child: QrImageView(
                data:
                    'qr.boss.top/point/transfer/${user.userModel.value?.numberId}',
                // version: QrVersions.auto,
              ),
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
              child: Row(
                children: [
                  const Text(
                    '收款账号',
                    style: TextStyle(fontSize: 14, color: Color(0xff999999)),
                  ),
                  SizedBox(width: 8.h),
                  Expanded(
                    child: Obx(
                      () => Text(
                        user.userModel.value!.numberId.toString(),
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 48.w,
                    child: AuthButton(
                        height: 24,
                        fontSize: 12,
                        text: '复制',
                        onPressed: () {
                          copy(user.userModel.value!.numberId.toString());
                        }),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
