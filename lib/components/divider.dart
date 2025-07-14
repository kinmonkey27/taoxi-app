import 'package:flutter/material.dart';

class DividerLine extends StatelessWidget {
  final double? padding;

  const DividerLine({
    super.key,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: .4,
      height: 0,
      color: const Color(0xfff1f1f1),
      indent: padding ?? 16, // 如果传入的值是 null，则使用默认值 16
      endIndent: padding ?? 16, // 同上
    );
  }
}
