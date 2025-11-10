import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SaveButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? fontColor;
  final Color? bgColor;
  const SaveButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontColor,
    this.bgColor,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: FilledButton(
        style: FilledButton.styleFrom(
          minimumSize: Size(30.w, 20.h),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.r)),
          ),
          backgroundColor: bgColor ?? const Color(0xfff2c83a),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              fontSize: 11.w, color: fontColor ?? const Color(0xff333333)),
        ),
      ),
    );
  }
}

class ConfirmButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isEnabled;
  final bool isPadding;
  final double? padding;
  final Color? color;
  final double? fontSize;
  const ConfirmButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
    this.isPadding = true,
    this.color,
    this.fontSize,
    this.padding,
  });
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: isPadding,
      child: Container(
        width: double.infinity,
        // padding: isPadding
        //     ? EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0)
        //     : EdgeInsets.zero,
        child: FilledButton.tonal(
          style: FilledButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: padding ?? 12.h,
            ),
            backgroundColor: color ?? Color(0xffFFCD01),
            disabledBackgroundColor: Color(0x70FFCD01),
            textStyle: TextStyle(fontSize: fontSize ?? 14.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.w),
            ),
          ),
          onPressed: isEnabled ? onPressed : null,
          child: Text(text),
        ),
      ),
    );
  }
}
