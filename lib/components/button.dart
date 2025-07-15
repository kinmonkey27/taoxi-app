import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SaveButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const SaveButton({
    super.key,
    required this.text,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w),
      child: FilledButton(
        style: FilledButton.styleFrom(
          minimumSize: Size(40.w, 20.h),
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4.r)),
          ),
          backgroundColor: const Color(0xff3F6DE9),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(fontSize: 12.w),
        ),
      ),
    );
  }
}

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? img;
  final double? height;
  final double? padding;
  final double? fontSize;
  final double? borderRadius;
  final bool? read;

  const AuthButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.img,
    this.height,
    this.padding,
    this.fontSize,
    this.borderRadius,
    this.read,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height ?? 44.h,
        padding: EdgeInsets.symmetric(horizontal: padding ?? 0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: read == false
                  ? [
                      Color(0x501081FF),
                      Color(0x501F61FF),
                    ]
                  : [
                      Color(0xff1081FF),
                      Color(0xff1F61FF),
                    ]),
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (img != null) ...[
              img!,
              SizedBox(width: 8.w),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: fontSize ?? 16.w,
                color: Color(0xffffffff),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
