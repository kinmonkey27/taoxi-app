import 'package:boss_im/pages/discovery/post/post_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class PostDetailPage extends StatelessWidget {
  final post = Get.find<PostLogic>();

  PostDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('post'.tr),
      ),
      body: Obx(
        () => ListView(
          children: [
            Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Color(0xffffffff),
                ),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(18.w),
                        child: Image.network(
                          post.postModel.value!.org.avatar,
                          width: 36.w,
                          height: 36.h,
                        ),
                      ),
                      title: Text(
                        post.postModel.value?.org.title ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff333333),
                        ),
                      ),
                      subtitle: Text(
                        post.postModel.value?.createdAt ?? '',
                        style:
                            TextStyle(fontSize: 12, color: Color(0xff999999)),
                      ),
                    ),
                    HtmlWidget(
                      post.postModel.value?.content ?? '',
                      textStyle: const TextStyle(
                          fontSize: 14, color: Color(0xff333333)),
                    ),
                    SizedBox(height: 12.h),
                    GridView.count(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: List.generate(
                        post.postModel.value?.medias.length ?? 0,
                        (index) {
                          final item = post.postModel.value!.medias[index];
                          return GestureDetector(
                            onTap: () {
                              // Get.to(() => ImageView(url: post.postModel.value!.medias, index: index));
                            },
                            child: Container(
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
                            ),
                          );
                        },
                      ),
                    ),
                    TextButton(
                      onPressed: post.like,
                      child: Column(
                        children: [
                          post.postModel.value?.approveStatus == 1
                              ? const Icon(Icons.thumb_up,
                                  size: 20, color: Color(0xffc33a31))
                              : const Icon(Icons.thumb_up_alt_outlined,
                                  size: 20, color: Color(0xff666666)),
                          const SizedBox(width: 5),
                          Text(
                            post.postModel.value?.approveNum.toString() ?? '',
                            style: TextStyle(
                                color: post.postModel.value!.approveStatus == 1
                                    ? const Color(0xffc33a31)
                                    : const Color(0xff666666)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
