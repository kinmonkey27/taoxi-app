import 'package:boss_im/components/list.dart';
import 'package:boss_im/pages/discovery/news/news_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsPage extends StatelessWidget {
  final logic = Get.find<NewsLogic>();

  NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('news'.tr),
      ),
      body: Obx(() {
        final list = logic.baseLogic.list;
        return RefreshList(
          controller: logic.baseLogic.refreshController,
          onRefresh: logic.baseLogic.onRefresh,
          onLoading: logic.baseLogic.onLoading,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              return GestureDetector(
                onTap: () async {
                  logic.id.value = item.uuid;
                  await logic.getInfo();
                },
                behavior: HitTestBehavior.translucent,
                child: Container(
                  decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(10.r)),
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  height: 114.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: TextStyle(
                                color: Color(0xff333333),
                                fontWeight: FontWeight.w600,
                                fontSize: 15.w,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              item.description,
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff999999),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6.r),
                          border:
                              Border.all(width: .5.w, color: Color(0xffeeeeee)),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: CachedNetworkImage(
                            imageUrl: item.thumbUrl,
                            width: 90.w,
                            height: 90.h,
                            memCacheWidth: 180, // 限制解码宽度
                            memCacheHeight: 180, // 限制解码高度
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Container(color: Color(0xfff1f1f1)),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
