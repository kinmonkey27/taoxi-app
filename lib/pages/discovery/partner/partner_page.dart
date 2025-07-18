import 'package:boss_im/enum/data.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'partner_logic.dart';
import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PartnerPage extends StatefulWidget {
  const PartnerPage({super.key});

  @override
  PartnerPageState createState() => PartnerPageState();
}

class PartnerPageState extends State<PartnerPage> {
  final partner = Get.find<PartnerLogic>();

  void showPhotoViewer(
      BuildContext context, int initialIndex, List galleryItems) {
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
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(partner.circleType.value == ''
              ? 'partnerCircle'.tr
              : 'myPost'.tr),
          actions: [
            if (partner.circleType.value == '')
              GestureDetector(
                  onTap: () async {
                    partner.circleType.value = 'self';
                    partner.list.value = [];
                    partner.refreshData();
                    final result = await Get.toNamed(AppRoutes.myCirclePage);
                    if (result == null) {
                      partner.circleType.value = '';
                      partner.list.value = [];
                      partner.refreshData();
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.only(right: 16),
                    child: Image.asset(
                      'assets/images/icons/partner_mine.png',
                      width: 20,
                    ),
                  ))
          ],
        ),
        body: EasyRefresh(
          onRefresh: partner.refreshData,
          onLoad: partner.getList,
          footer: const ClassicFooter(position: IndicatorPosition.locator),
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
            itemCount: partner.list.length,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemBuilder: (BuildContext context, int index) {
              final item = partner.list[index];
              return Container(
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16.w),
                          child: Image.network(
                            item.orgInfo.avatar,
                            width: 32.w,
                            height: 32.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  item.orgInfo.title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (partner.circleType.value == 'self')
                                  auditStatus(item.status),
                                if (item.status == 'PUBLISHED')
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.r),
                                      color: Color(0xffF9E3B8),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 4.w, vertical: 2.h),
                                    margin: EdgeInsets.only(left: 8.w),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Image.asset(
                                            'assets/images/icons/BTB.png',
                                            width: 12,
                                            fit: BoxFit.cover),
                                        SizedBox(width: 2.w),
                                        Text(
                                          'rewardBtb'
                                              .trArgs([item.giveBt.toString()]),
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: Color(0xff7F4E20)),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              item.createdAt.toString(),
                              style: TextStyle(
                                  fontSize: 12, color: Color(0xff999999)),
                            ),
                          ],
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () async {
                            await partner.like(item.uuid);
                            if (item.isLike == 0) {
                              setState(() {
                                item.isLike = 1; // 更新为已点赞状态
                                item.likeNum += 1; // 点赞数量加 1
                              });
                            } else {
                              setState(() {
                                item.isLike = 0; // 更新为未点赞状态
                                item.likeNum -= 1; // 点赞数量减 1
                              });
                            }
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                item.isLike == 0
                                    ? 'assets/images/icons/like_cancel.png'
                                    : 'assets/images/icons/like.png',
                                width: 16,
                              ),
                              Text(
                                item.likeNum.toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff333333),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 8.h),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            item.moment,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                        GridView.count(
                          padding: EdgeInsets.only(top: 8.h),
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: item.images.map((i) {
                            final index = item.images.indexOf(i);
                            return GestureDetector(
                              onTap: () =>
                                  showPhotoViewer(context, index, item.images),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6.r),
                                  border: Border.all(
                                      width: .5.w, color: Color(0xffeeeeee)),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(6.r),
                                  child: Image.network(
                                    i,
                                    width: 150.w,
                                    height: 150.h,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        if (item.status == 'UNPUBLISHED')
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0x10F32423),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            margin: EdgeInsets.only(top: 8.h),
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 8.h),
                            child: Row(
                              children: [
                                Text(
                                  'reasonForRejection'.tr,
                                  style: TextStyle(
                                      color: Color(0xffF93940), fontSize: 12),
                                ),
                                Text(
                                  item.mark,
                                  style: TextStyle(
                                      color: Color(0xff999999), fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: partner.circleType.value == ''
            ? GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.partnerCreatePage);
                },
                child: Image.asset(
                  'assets/images/icons/partner_release.png',
                  width: 48.w,
                ),
              )
            : null,
      ),
    );
  }

  Widget auditStatus(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "DRAFT":
        bgColor = Color(0xffd8e1fc);
        textColor = Color(0xff4269f6);
        break;
      case "PUBLISHED":
        bgColor = Color(0xffd3efda);
        textColor = Color(0xff50b04c);
        break;
      case "UNPUBLISHED":
        bgColor = Color(0xffe7e7e7);
        textColor = Color(0xff888888);
        break;
      default:
        bgColor = Color(0xffd8e1fc);
        textColor = Color(0xff4269f6);
    }
    return Container(
      margin: EdgeInsets.only(left: 8),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: bgColor,
      ),
      child: Text(
        PartnerTypeEnum.getLabel(status).tr,
        style: TextStyle(fontSize: 10, color: textColor),
      ),
    );
  }
}

class PhotoViewerPage extends StatelessWidget {
  final int initialIndex;
  final List galleryItems;

  const PhotoViewerPage({
    super.key,
    required this.initialIndex,
    required this.galleryItems,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Stack(
          children: <Widget>[
            GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                )),
            Center(
              child: PhotoViewGallery.builder(
                scrollPhysics: const BouncingScrollPhysics(),
                builder: (BuildContext context, int index) {
                  return PhotoViewGalleryPageOptions(
                    imageProvider: NetworkImage(galleryItems[index]),
                    initialScale: PhotoViewComputedScale.contained,
                    heroAttributes:
                        PhotoViewHeroAttributes(tag: galleryItems[index]),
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
