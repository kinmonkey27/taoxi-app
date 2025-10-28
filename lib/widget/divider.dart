import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividerLine extends StatelessWidget {
  final double? padding;

  const DividerLine({
    super.key,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: .6.h,
      height: 0,
      color: const Color(0xfff1f1f1),
      indent: padding ?? 15.w,
      endIndent: padding ?? 15.w,
    );
  }
}
