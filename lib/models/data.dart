import 'package:flutter/material.dart';

///带图标带trailing
class Item {
  IconData? icon;
  final String title;
  String? subtitle;
  String? trailing;
  String? page;
  String? url;
  String? image;

  Color? iconColor; // 新增的图标颜色属性
  Item({
    this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.page,
    this.url,
    this.image,
    this.iconColor,
  });
}
