import 'dart:io';

import 'package:boss_im/api/common.dart';
import 'package:boss_im/components/button.dart';

import 'tribe_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class TribeCreatePage extends StatefulWidget {
  const TribeCreatePage({super.key});

  @override
  State<TribeCreatePage> createState() => _PartnerCreatePageState();
}

class _PartnerCreatePageState extends State<TribeCreatePage> {
  final logic = Get.find<TribeLogic>();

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
    if (logic.loading.value) return;
    setState(() => logic.loading.value = true);
    for (var imageFile in pickedImages) {
      File convertedFile = File(imageFile.path);
      // int fileSize = await convertedFile.length();
      final data = await updateImg(convertedFile);
      setState(() {
        logic.images.add(data['source_url']);
      });
    }
    setState(() => logic.loading.value = false);
  }

  Future<File> testCompressAndGetFile(File file, String targetPath) async {
    var xResult = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 80,
    );
    if (xResult == null) throw Exception("压缩失败");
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
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text('发布'),
        ),
        body: Stack(
          children: [
            GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(15.r),
                  ),
                ),
                child: ListView(
                  children: [
                    TextFormField(
                      maxLines: null,
                      minLines: 3,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: '说说你的感受',
                        hintStyle: TextStyle(
                          fontSize: 14.w,
                          color: Color(0x401E242E),
                        ),
                      ),
                      onChanged: (value) => logic.desc.value = value,
                    ),
                    GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8.w,
                        mainAxisSpacing: 4.h,
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: logic.images.length +
                          (logic.images.length < 9 ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == logic.images.length &&
                            logic.images.length < 9) {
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
                                  color: Color(0xfff6f6f7),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.photo_camera,
                                      size: 28,
                                      color: Color(0xffcccccc),
                                    ),
                                    Text(
                                      '上传图片',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xff999999),
                                      ),
                                    ),
                                    Text(
                                      '最多9张',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xff999999),
                                      ),
                                    ),
                                  ],
                                ),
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
                                        context, index, logic.images);
                                  },
                                  child: SizedBox(
                                    width: 90.w,
                                    height: 90.h,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6.r),
                                      child: Image.network(
                                        logic.images[index],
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
                                    logic.images.removeAt(index);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffffffff),
                                      borderRadius: BorderRadius.circular(10),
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
                    ),
                    Divider(
                      height: 30.h,
                      thickness: .5.h,
                      color: Color(0xffEEEEEE),
                    ),
                    InkWell(
                      onTap: () {
                        logic.sticky.value = logic.sticky.value == 1 ? 0 : 1;
                      },
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '是否置顶',
                                style: TextStyle(
                                  fontSize: 15.w,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff333333),
                                ),
                              ),
                              Text(
                                '置顶后，发布的内容将享有1小时置顶权限',
                                style: TextStyle(
                                  fontSize: 12.w,
                                  color: Color(0xff999999),
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          logic.sticky.value == 0
                              ? Icon(
                                  Icons.toggle_off_rounded,
                                  size: 40.w,
                                  color: Color(0xfff1f1f1),
                                )
                              : Icon(
                                  Icons.toggle_on_rounded,
                                  size: 40.w,
                                  color: Color(0xff3b7af9),
                                )
                        ],
                      ),
                    ),
                    Divider(
                      height: 30.h,
                      thickness: .5.h,
                      color: Color(0xffEEEEEE),
                    ),
                    Text(
                      '提示:尊敬的用户，请您注意在发布内容前，确保您的言论不包含以下内容:色情、暴力、种族其实、'
                      '人身攻击、侵犯他人隐私等不良内容。我们致力于营造一个健康、积极交流的环境，希望您能够遵守社区准则，'
                      '共同维护良好的氛围，谢谢您的配合!',
                      style:
                          TextStyle(color: Color(0x501E242E), fontSize: 11.w),
                    ),
                  ],
                ),
              ),
            ),
            if (logic.loading.value) Center(child: CircularProgressIndicator()),
          ],
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            boxShadow: [
              BoxShadow(
                color: Color(0x10000000),
                blurRadius: 5.r,
                spreadRadius: 1.r,
                offset: Offset(0, -2.h),
              ),
            ],
          ),
          child: SafeArea(
            child: AuthButton(
              text:
                  '${logic.sticky.value == 0 ? logic.price.value : logic.stickyPrice.value} BTB发布',
              onPressed: logic.create,
            ),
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
