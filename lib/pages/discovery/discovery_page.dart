import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DiscoveryPage extends StatelessWidget {
  const DiscoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> pageList = [
      {
        "icon": "assets/images/icons/discovery_post.png",
        "title": "post".tr,
        "trailing": "",
        "page": AppRoutes.postPage
      },
      {
        "icon": "assets/images/icons/discovery_news.png",
        "title": "news".tr,
        "trailing": "",
        "page": AppRoutes.newsPage
      },
      {
        "icon": "assets/images/icons/discovery_materials.png",
        "title": "materials".tr,
        "trailing": "",
        "page": AppRoutes.materialsPage
      },
    ];

    return Scaffold(
      appBar: AppBar(),
      body: Container(
        margin: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xffffffff),
        ),
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(0, 0, 0, 4.h),
          itemExtent: 52,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: pageList.length,
          itemBuilder: (context, index) {
            final item = pageList[index];
            return GestureDetector(
              onTap: () => Get.toNamed(item['page']),
              behavior: HitTestBehavior.translucent,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  children: [
                    Image.asset(item['icon'], width: 32),
                    SizedBox(width: 4.w),
                    Text(item['title']),
                    Spacer(),
                    Text(
                      item['trailing'],
                      style: TextStyle(
                        fontSize: 12,
                        color: pageList.length - 1 == index
                            ? Color(0xff427af9)
                            : Color(0xff999999),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(width: 4.w),
                    Image.asset('assets/images/icons/navigate.png',
                        width: 12.w),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
