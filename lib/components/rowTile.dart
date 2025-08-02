import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? img;
  final Widget? icon;

  const RowTile({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
    this.img,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget? trailingWidget;

    if (icon != null) {
      trailingWidget = icon!;
    } else if (onTap != null) {
      trailingWidget = Image.asset(
        'assets/images/icons/navigate.png',
        width: 14.w,
      );
    } else {
      trailingWidget = SizedBox(width: 14.w);
    }

    Widget content = Row(
      children: [
        Text(title),
        const Spacer(),
        if (subtitle != null)
          Text(
            subtitle!,
            style: TextStyle(fontSize: 14.w, color: Color(0xff666666)),
          ),
        if (img != null)
          Container(
            padding: EdgeInsets.only(left: 4.w),
            child: img!,
          ),
        SizedBox(width: 4.w),
        trailingWidget,
      ],
    );

    return ListTile(
      contentPadding: EdgeInsets.fromLTRB(15.w, 0, 15.w, 0),
      title: content,
      onTap: onTap,
    );
  }
}

class SettingView extends StatelessWidget {
  final List<Widget> children;

  const SettingView({
    super.key,
    this.children = const [], // 默认为空列表
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(15.r)),
      ),
      clipBehavior: Clip.hardEdge,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: children,
        ),
      ),
    );
  }
}
