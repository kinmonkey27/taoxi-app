import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    Key? key,
    this.title,
    this.url,
    this.content,
    this.rightText,
    this.leftText,
    this.onTapLeft,
    this.onTapRight,
  }) : super(key: key);
  final String? title;
  final String? url;
  final String? content;
  final String? rightText;
  final String? leftText;
  final Function()? onTapLeft;
  final Function()? onTapRight;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Container(
            width: 280.w,
            color: const Color(0xFFFFFFFF),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 20.h,
                  ),
                  child: Text(title ?? '',
                      style:
                          TextStyle(fontSize: 14.w, color: Color(0xff333333))),
                ),
                Divider(
                  color: const Color(0xFFE8EAEF),
                  height: 0.5.h,
                ),
                Row(
                  children: [
                    _button(
                      bgColor: const Color(0xFFFFFFFF),
                      text: leftText ?? 'cancel'.tr,
                      textStyle: TextStyle(
                        color: Color(0xFF0C1C33),
                        fontSize: 17.sp,
                      ),
                      onTap: () {
                        Get.back(result: false);
                        if (onTapLeft != null) onTapLeft!(); // 可选回调
                      },
                    ),
                    Container(
                      color: const Color(0xFFE8EAEF),
                      width: 0.5.w,
                      height: 48.h,
                    ),
                    _button(
                      bgColor: const Color(0xFFFFFFFF),
                      text: rightText ?? 'confirm'.tr,
                      textStyle: TextStyle(
                        color: const Color(0xFF1576FF),
                        fontSize: 17.sp,
                      ),
                      onTap: () {
                        Get.back(result: true);
                        if (onTapRight != null) onTapRight!(); // 可选回调
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _button({
    required Color bgColor,
    required String text,
    required TextStyle textStyle,
    Function()? onTap,
  }) =>
      Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              // borderRadius: BorderRadius.circular(6),
              color: bgColor,
            ),
            height: 48.h,
            alignment: Alignment.center,
            child: Text(
              text,
              style: textStyle,
            ),
          ),
        ),
      );
}
