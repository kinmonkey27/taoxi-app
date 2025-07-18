import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BulletinDetailPage extends StatelessWidget {
  final user = Get.find<BossLogic>();
  BulletinDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('noticeDetail'.tr),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1), // 阴影的颜色和透明度
              spreadRadius: 3, // 扩散程度，数值越大，阴影越分散，范围越大
              blurRadius: 7, // 模糊半径，数值越大，阴影越模糊
              offset: Offset(0, 3), // 偏移量，可以通过x,y值调整阴影的位置
            ),
          ],
        ),
        child: ListView(
          children: [
            ListTile(
              title: Text(
                user.partnerModel.value!.desc,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                "publishedAt".trArgs([user.partnerModel.value!.updatedAt]),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: HtmlWidget(user.partnerModel.value?.content! ?? ''),
            ),
          ],
        ),
      ),
    );
  }
}
