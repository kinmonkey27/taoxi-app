import 'dart:io';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/image_view.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'partner_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marquee/marquee.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class PartnerCreatePage extends StatefulWidget {
  const PartnerCreatePage({super.key});

  @override
  State<PartnerCreatePage> createState() => _PartnerCreatePageState();
}

class _PartnerCreatePageState extends State<PartnerCreatePage> {
  final partner = Get.find<PartnerLogic>();
  final TextEditingController content = TextEditingController();
  final TextEditingController description = TextEditingController();
  String platformValue = '';
  var imageList = <String>[].obs;
  bool isLoading = false;

  List<Map<String, dynamic>> platformList = [
    {'label': 'douyin'.tr, 'value': 'dy'},
    {'label': 'wechatMoments'.tr, 'value': 'wechat'},
    {'label': 'kuaishou'.tr, 'value': 'ks'},
    {'label': 'xiaohongshu'.tr, 'value': 'redBook'},
    {'label': 'weixinOfficialAccount'.tr, 'value': 'wechatOpen'},
    {'label': 'videoAccount'.tr, 'value': 'wechatVideo'},
    {'label': 'weibo'.tr, 'value': 'weibo'},
  ];

  List<String> filterLabelsByValue(
      List<Map<String, dynamic>> platforms, String value) {
    return platforms
        .where((item) => item['value'] == value)
        .map((item) => item['label'] as String)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('publishPartnerCircle'.tr),
      ),
      body: Stack(
        children: [
          GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: ListView(
              children: [
                Container(
                  color: Color(0xffCCE6FF),
                  height: 38.h,
                  child: Marquee(
                    text: 'postPartnerCircleTip'.tr,
                    style: TextStyle(color: Color(0xff007FFF)),
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/partner_circle_bg.png',
                        height: 40.h,
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 2.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'downloadMaterials'.tr,
                              style: TextStyle(color: Color(0xff333333)),
                            ),
                            Text(
                              'publicPromotion'.tr,
                              style: TextStyle(color: Color(0xff333333)),
                            ),
                            Text(
                              'publishPartnerCircle'.tr,
                              style: TextStyle(color: Color(0xff333333)),
                            ),
                            Text(
                              'reviewReward'.tr,
                              style: TextStyle(color: Color(0xff333333)),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        child: Row(
                          children: [
                            SizedBox(width: 16.w),
                            Text(
                              'fillInInformation'.tr,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xff333333),
                              ),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                Get.toNamed(AppRoutes.protocolDetailPage,
                                    arguments: {'code': 'circlerules'});
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xffcccccc),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8.w, vertical: 2.h),
                                child: Text(
                                  'circleTutorial'.tr,
                                  style: TextStyle(
                                    color: Color(0xffffffff),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      DividerLine(),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet<void>(
                            context: context,
                            builder: (BuildContext context) {
                              return Container(
                                height: 320.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: const Color(0xffffffff),
                                ),
                                child: SafeArea(
                                  child: ListView.separated(
                                    separatorBuilder: (context, index) =>
                                        const DividerLine(),
                                    itemCount: platformList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final item = platformList[index];
                                      return ListTile(
                                        title:
                                            Center(child: Text(item['label'])),
                                        onTap: () {
                                          Navigator.pop(context);
                                          setState(() {
                                            platformValue = item['value'];
                                          });
                                        },
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        behavior: HitTestBehavior.translucent,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 12.h),
                          child: Row(
                            children: [
                              Text(
                                'promotionPlatform'.tr,
                                style: TextStyle(
                                  color: Color(0xff666666),
                                ),
                              ),
                              Spacer(),
                              platformValue == ''
                                  ? Text(
                                      'pleaseSelectPlatform'.tr,
                                      style: TextStyle(
                                        color: Color(0xffcccccc),
                                      ),
                                    )
                                  : Text(
                                      filterLabelsByValue(
                                              platformList, platformValue)
                                          .join(", "),
                                      style: TextStyle(
                                        color: Color(0xff333333),
                                      ),
                                    ),
                              Image.asset(
                                'assets/images/icons/navigate.png',
                                width: 12.w,
                              ),
                            ],
                          ),
                        ),
                      ),
                      DividerLine(),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 14.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'promotionalContent'.tr,
                              style: TextStyle(
                                color: Color(0xff666666),
                              ),
                            ),
                            TextFormField(
                              controller: content,
                              maxLines: null,
                              minLines: 3,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'pasteContentLink'.tr,
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xffcccccc),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      DividerLine(),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 12.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'postDescription'.tr,
                              style: TextStyle(
                                color: Color(0xff666666),
                              ),
                            ),
                            TextFormField(
                              controller: description,
                              maxLines: null,
                              minLines: 2,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'currentThoughts'.tr,
                                  hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: Color(0xffcccccc),
                                  )),
                            ),
                          ],
                        ),
                      ),
                      DividerLine(),
                      Obx(
                        () => Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 14.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'wechatMomentsScreenshot'.tr,
                                style: TextStyle(
                                  color: Color(0xff666666),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 1.0,
                                  crossAxisSpacing: 10.w,
                                  mainAxisSpacing: 10.h,
                                ),
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: imageList.length + 1,
                                itemBuilder: (context, index) {
                                  if (index == imageList.length) {
                                    return GestureDetector(
                                      onTap: () async =>
                                          await pickImages(imageList),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xfff6f6f7),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(
                                          Icons.photo_camera,
                                          color: Color(0xffd8d8d8),
                                        ),
                                      ),
                                    );
                                  }
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.r),
                                      image: DecorationImage(
                                        image: NetworkImage(imageList[index]),
                                        alignment: Alignment.topCenter,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: InkWell(
                                      onTap: () {
                                        Get.to(() => ImageView(
                                            list: imageList, index: index));
                                      },
                                      child: GestureDetector(
                                        onTap: () => imageList.removeAt(index),
                                        child: Transform.translate(
                                          offset: Offset(48.w, -48.h),
                                          child: Icon(Icons.cancel,
                                              color: Color(0xff999999)),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isLoading) Center(child: CircularProgressIndicator()),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        color: Color(0xffffffff),
        child: SafeArea(
          child: AuthButton(
            text: 'submit'.tr,
            onPressed: () async {
              if (platformValue == '') {
                return ToastTitle.showToast('pleaseSelectPlatform'.tr);
              }
              if (imageList.isEmpty) {
                return ToastTitle.showToast('pleaseUploadScreenshot'.tr);
              }
              partner.circle(
                  platformValue, content.text, description.text, imageList);
            },
          ),
        ),
      ),
    );
  }
}

class PhotoViewerPage extends StatelessWidget {
  final int initialIndex;
  final List list;
  const PhotoViewerPage({
    super.key,
    required this.initialIndex,
    required this.list,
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
              ),
            ),
            Center(
              child: PhotoViewGallery.builder(
                scrollPhysics: const BouncingScrollPhysics(),
                builder: (BuildContext context, int index) {
                  return PhotoViewGalleryPageOptions(
                    imageProvider: NetworkImage(list[index]),
                    initialScale: PhotoViewComputedScale.contained,
                    heroAttributes: PhotoViewHeroAttributes(tag: list[index]),
                  );
                },
                itemCount: list.length,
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

class ImagePreviewPage extends StatelessWidget {
  final String imagePath;

  const ImagePreviewPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Image.file(
          File(imagePath),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
