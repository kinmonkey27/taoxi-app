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

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? img;
  final double? height;
  final double? padding;
  final double? fontSize;
  final double? borderRadius;
  final bool? read;
  final bool? border;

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
    this.border = false,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
          height: height ?? 44.h,
          padding: EdgeInsets.symmetric(horizontal: padding ?? 0),
          decoration: BoxDecoration(
              gradient: border == false
                  ? LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: read == false
                          ? [Color(0x501081FF), Color(0x501F61FF)]
                          : [Color(0xff1081FF), Color(0xff1F61FF)],
                    )
                  : null,
              borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
              border: border == true
                  ? Border.all(
                      width: .5.w,
                      color: Colors.grey.withOpacity(.5.w),
                    )
                  : null),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: fontSize ?? 14.w,
                color: border == true ? Color(0xff333333) : Color(0xffffffff),
              ),
            ),
          )),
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
    return Container(
      width: double.infinity,
      padding: isPadding
          ? EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 36.h)
          : EdgeInsets.zero,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          padding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: padding ?? 12.h),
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
    );
  }
}
