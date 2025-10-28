import 'dart:io';

import 'package:boss_im/api/common.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class ImageView extends StatelessWidget {
  final List<String> list;
  final int index;

  const ImageView({
    super.key,
    required this.list,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PhotoViewGallery.builder(
            itemCount: list.length,
            builder: (_, i) => PhotoViewGalleryPageOptions(
              imageProvider: NetworkImage(list[i]),
              initialScale: PhotoViewComputedScale.contained,
            ),
            pageController: PageController(initialPage: index),
            backgroundDecoration:
                const BoxDecoration(color: Colors.transparent),
          ),
          // 点击任意处退出
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              behavior: HitTestBehavior.opaque,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> pickImages(imageList) async {
  final picker = ImagePicker();
  List<XFile> pickedImages;
  pickedImages = await picker.pickMultiImage();
  for (var imageFile in pickedImages) {
    File convertedFile = File(imageFile.path);
    final data = await updateImg(convertedFile);
    imageList.add(data['source_url']);
  }
}

Future<void> pickImage(void Function(String url) onImagePicked) async {
  final picker = ImagePicker();
  XFile? pickedFile;
  try {
    pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;
    File convertedFile = File(pickedFile.path);
    final data = await updateImg(convertedFile);
    String url = data['source_url'];
    onImagePicked(url);
  } catch (e) {
    print('图片选择或上传失败: $e');
  }
}
