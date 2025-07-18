import 'package:boss_im/models/post.dart';
import 'package:boss_im/pages/discovery/post/post_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:get/get.dart';

class PostDetailPage extends StatelessWidget {
  final post = Get.find<PostLogic>();

  PostDetailPage({super.key});
  void showPhotoViewer(
      BuildContext context, int initialIndex, List<MediaModel> galleryItems) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PhotoViewerPage(
            initialIndex: initialIndex, galleryItems: galleryItems),
      ),
    );
  }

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
                            onTap: () => showPhotoViewer(
                                context, index, post.postModel.value!.medias),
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

class PhotoViewerPage extends StatelessWidget {
  final int initialIndex;
  final List<MediaModel> galleryItems;

  const PhotoViewerPage({
    super.key,
    required this.initialIndex,
    required this.galleryItems,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // 设置背景颜色为黑色
      body: GestureDetector(
        onTap: () {
          Navigator.pop(context); // 点击背景关闭图片查看器
        },
        child: Stack(
          children: <Widget>[
            GestureDetector(
              onTap: () {
                Navigator.pop(context); // 点击背景关闭图片查看器
              },
              child: Container(
                color: Colors.black.withOpacity(0.5), // 添加半透明遮罩层
              ),
            ),
            Center(
              child: PhotoViewGallery.builder(
                scrollPhysics: const BouncingScrollPhysics(),
                builder: (BuildContext context, int index) {
                  return PhotoViewGalleryPageOptions(
                    imageProvider: NetworkImage(galleryItems[index].url),
                    initialScale: PhotoViewComputedScale.contained,
                    heroAttributes:
                        PhotoViewHeroAttributes(tag: galleryItems[index].url),
                  );
                },
                itemCount: galleryItems.length,
                loadingBuilder: (context, event) => Center(
                  child: SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: CircularProgressIndicator(
                      value: event == null
                          ? 0
                          : event.cumulativeBytesLoaded /
                              event.expectedTotalBytes!,
                    ),
                  ),
                ),
                backgroundDecoration:
                    const BoxDecoration(color: Colors.transparent), // 设置为透明
                pageController: PageController(initialPage: initialIndex),
                onPageChanged: (index) {
                  // 这里可以处理页面改变的逻辑
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
