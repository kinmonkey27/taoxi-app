import 'dart:io';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/api/feedback.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController desc = TextEditingController();
  String platformValue = '';
  List<String> imageList = [];
  bool isLoading = false;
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
      final data = await updateImg(convertedFile);
      setState(() {
        imageList.add(data['source_url']);
      });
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
      appBar: AppBar(
        title: Text('feedback'.tr),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'problemDescription'.tr,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 4),
              TextFormField(
                controller: desc,
                maxLines: null,
                minLines: 3,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'descriptionInputPrompt'.tr,
                  hintStyle: TextStyle(
                      color: Color(0xffcccccc),
                      fontWeight: FontWeight.normal,
                      fontSize: 14),
                ),
              ),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.0,
                  crossAxisSpacing: 12,
                ),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: imageList.length + (imageList.length < 3 ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == imageList.length && imageList.length < 3) {
                    return GestureDetector(
                      onTap: () async {
                        await pickImages(true);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xffF2F3F7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.photo_camera,
                              size: 28,
                              color: Color(0xffcccccc),
                            ),
                            Text(
                              'uploadImage'.tr,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff999999),
                              ),
                            ),
                            Text(
                              'maxThreeImages'.tr,
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xff999999),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      GestureDetector(
                        onTap: () {
                          showImagePreview(context, index, imageList);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            imageList[index],
                            fit: BoxFit.cover,
                          ),
                        ),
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
                          child: Icon(
                            Icons.cancel,
                            size: 26,
                            color: Color(0xffcccccc),
                          ),
                        ),
                      )
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffDFDFDF),
              spreadRadius: .2,
            ),
          ],
        ),
        child: SafeArea(
          child: AuthButton(
            text: 'submit'.tr,
            onPressed: () async {
              if (desc.text.isEmpty) {
                return ToastTitle.showToast(
                    'cannotBeEmpty'.trArgs(['problemDescription'.tr]));
              }
              try {
                await uploadFeedback({
                  'desc': desc.text,
                  'images': imageList,
                });
                ToastTitle.showToast('success'.trArgs(['submit'.tr]));
                Get.back();
              } catch (e) {
                print(e);
              }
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
