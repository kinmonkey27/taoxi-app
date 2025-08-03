import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class MyCodePage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  MyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('myQrCode'.tr),
      ),
      body: Obx(() {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 36.w, vertical: 10.h),
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: const Color(0xffffffff),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: CircleAvatar(
                  radius: 20.w,
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(user.userModel.value!.avatar),
                ),
                title: Text(
                  user.userModel.value!.nickname,
                  style: TextStyle(fontSize: 17.w, color: Color(0xff1E242E)),
                ),
                subtitle: Text(
                  user.userModel.value!.numberId.toString(),
                  style: TextStyle(color: Color(0x501E242E), fontSize: 14.w),
                ),
              ),
              QrImageView(
                data: 'qr.boss.top/${user.userModel.value!.numberId}',
                size: 240.w,
              ),
              SizedBox(height: 24.h),
            ],
          ),
        );
      }),
    );
  }
}
