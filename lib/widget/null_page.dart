import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NullPage extends StatelessWidget {
  const NullPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/null.png',
            width: 240.w,
            height: 224.h,
          ),
          Text(
            'noDataAvailable'.tr,
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
