import 'package:boss_im/pages/discovery/post/post_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart' show parse;
import 'package:get/get.dart';
import 'package:boss_im/components/list.dart'; // ✅ 导入 RefreshList

class PostPage extends StatelessWidget {
  final logic = Get.find<PostLogic>();

  PostPage({super.key});

  // String extractPlainText(String htmlContent) {
  //   final document = parse(htmlContent);
  //   return document.body?.text ?? ''; // 提取body中的纯文本
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('post'.tr),
      ),
      body: Obx(() {
        final list = logic.baseLogic.list;
        return RefreshList(
          controller: logic.baseLogic.refreshController,
          onRefresh: logic.baseLogic.onRefresh,
          onLoading: logic.baseLogic.onLoading,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
            itemCount: list.length,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemBuilder: (BuildContext context, int index) {
              final item = list[index];
              return GestureDetector(
                onTap: () async {
                  logic.id.value = item.uuid;
                  await logic.getInfo();
                },
                behavior: HitTestBehavior.translucent,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16.w),
                            child: Image.network(
                              item.org.avatar,
                              width: 36.w,
                              height: 36.h,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.org.title,
                                style: TextStyle(
                                  fontSize: 14.w,
                                  color: Color(0xff333333),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                item.createdAt.toString(),
                                style: TextStyle(
                                    fontSize: 12.w, color: Color(0xff999999)),
                              ),
                            ],
                          )
                        ],
                      ),
                      HtmlWidget(item.content),
                      Container(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Text(
                          item.content,
                          style: TextStyle(
                              fontSize: 14.w, color: Color(0xff333333)),
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item.medias.isNotEmpty)
                        GridView.count(
                          padding: EdgeInsets.only(top: 8.h),
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: item.medias.take(9).map((item) {
                            return Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6.r),
                                border: Border.all(
                                    width: .5.w, color: Color(0xffeeeeee)),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6.r),
                                child: Image.network(
                                  item.url,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }).toList(),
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
