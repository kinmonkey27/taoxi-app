import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NullPage extends StatelessWidget {
  const NullPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 124.h),
          Image.asset(
            'assets/images/null.png',
            width: 240.w,
            height: 224.h,
          ),
          Text(
            'noDataAvailable'.tr,
            style: TextStyle(fontSize: 16, color: Color(0xff999999)),
          ),
          // SizedBox(height: 80.h)
        ],
      ),
    );
  }
}
