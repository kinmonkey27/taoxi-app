import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NullPage extends StatelessWidget {
  const NullPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/null.png',
            width: 240.w,
            height: 224.h,
          ),
          SizedBox(height: 16.h),
          Text(
            'noDataAvailable'.tr,
            style: TextStyle(fontSize: 16.w, color: Color(0xff999999)),
          ),
        ],
      ),
    );
  }
}
