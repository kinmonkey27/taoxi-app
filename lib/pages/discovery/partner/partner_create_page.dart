import 'dart:io';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'partner_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marquee/marquee.dart';
import 'package:image_picker/image_picker.dart';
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
  List<String> imageList = [];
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

  Future<void> pickImages(bool allowMultiple, {bool fromCamera = false}) async {
    final picker = ImagePicker();
    List<XFile> pickedImages;

    if (fromCamera) {
      final pickedFile = await picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        pickedImages = [pickedFile];
      } else {
        pickedImages = [];
      }
    } else {
      if (allowMultiple) {
        pickedImages = await picker.pickMultiImage();
      } else {
        final pickedFile = await picker.pickImage(source: ImageSource.gallery);
        if (pickedFile != null) {
          pickedImages = [pickedFile];
        } else {
          pickedImages = [];
        }
      }
    }
    if (isLoading) return;
    setState(() => isLoading = true);
    for (var imageFile in pickedImages) {
      File convertedFile = File(imageFile.path);
      // int fileSize = await convertedFile.length();
      final data = await updateImg(convertedFile);
      setState(() {
        imageList.add(data['source_url']);
      });
      // if (fileSize > 1024 * 1024 * 5) {
      //   var compressedFile = await testCompressAndGetFile(convertedFile,
      //       '${convertedFile.path.replaceAll('.jpg', '')}_compressed.jpg');
      //   final data = await updateImg(compressedFile);
      //   setState(() {
      //     imageList.add(data['source_url']);
      //   });
      // } else {
      //   final data = await updateImg(convertedFile);
      //   setState(() {
      //     imageList.add(data['source_url']);
      //   });
      // }
    }
    setState(() => isLoading = false);
  }

  Future<File> testCompressAndGetFile(File file, String targetPath) async {
    var xResult = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 80,
    );
    if (xResult == null) throw Exception("compressionFailed".tr);
    File resultFile = File(xResult.path);
    return resultFile;
  }

  void showImagePreview(
      BuildContext context, int initialIndex, List imageList) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PhotoViewerPage(initialIndex: initialIndex, list: imageList),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('publishPartnerCircle'.tr),
      ),
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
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
                      Container(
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
                                crossAxisSpacing: 8.w,
                                mainAxisSpacing: 4.h,
                              ),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: imageList.length + 1,
                              itemBuilder: (context, index) {
                                if (index == imageList.length) {
                                  return Container(
                                    alignment: Alignment.bottomLeft,
                                    width: 100.w,
                                    height: 100.h,
                                    child: GestureDetector(
                                      onTap: () async {
                                        await pickImages(true);
                                      },
                                      child: Container(
                                        width: 90.w,
                                        height: 90.h,
                                        decoration: BoxDecoration(
                                          color: Color(0xffF2F3F7),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(Icons.add,
                                            size: 36, color: Color(0xff8e8e8e)),
                                      ),
                                    ),
                                  );
                                }
                                return Stack(
                                  children: [
                                    Container(
                                      alignment: Alignment.bottomLeft,
                                      width: 100.w,
                                      height: 100.h,
                                      child: GestureDetector(
                                          onTap: () {
                                            showImagePreview(
                                                context, index, imageList);
                                          },
                                          child: SizedBox(
                                            width: 90.w,
                                            height: 90.h,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(6.r),
                                              child: Image.network(
                                                imageList[index],
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          )),
                                    ),
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              imageList.removeAt(index);
                                            });
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xffffffff),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Icon(
                                              Icons.cancel,
                                              size: 20,
                                              color: Color(0xffcccccc),
                                            ),
                                          )),
                                    )
                                  ],
                                );
                              },
                            )
                          ],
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
