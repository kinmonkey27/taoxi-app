import 'dart:io';

import 'package:boss_im/api/common.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:flutter_oss_aliyun/flutter_oss_aliyun.dart';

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

/// 单张上传
Future<String?> pickImage([ImageSource source = ImageSource.gallery]) async {
  try {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile == null) return null;
    final url = await uploadFileToOSS(pickedFile.path);
    return url;
  } catch (e) {
    print("图片选择或上传失败: $e");
    return null;
  }
}

/// 多张上传
Future<void> pickImages(List<String> imageList) async {
  final picker = ImagePicker();
  final pickedImages = await picker.pickMultiImage();

  if (pickedImages.isEmpty) return;

  try {
    // 并发上传：所有上传任务同时进行
    final uploadFutures = pickedImages.map((imageFile) async {
      final file = File(imageFile.path);
      final url = await uploadFileToOSS(file.path);
      return url;
    }).toList();

    // 等待所有上传完成
    final results = await Future.wait(uploadFutures);

    // 过滤掉 null（上传失败的）
    imageList.addAll(results.whereType<String>());
  } catch (e) {
    print("批量上传失败: $e");
  }
}

final Client ossClient = Client.init(
  stsUrl: 'http://47.116.195.57:8500/api/v100/util/up',
  ossEndpoint: "oss-cn-shanghai.aliyuncs.com",
  bucketName: "taoxi-prod",
);

Future<String?> uploadFileToOSS(String filePath, {String? objectKey}) async {
  try {
    final file = File(filePath);
    if (!await file.exists()) {
      print("文件不存在: $filePath");
      return null;
    }

    final bytes = await file.readAsBytes();
    final key = objectKey ??
        "uploads/${DateTime.now().millisecondsSinceEpoch}${file.path.split('/').last}";

    final resp = await ossClient.putObject(
      bytes,
      key,
      option: PutRequestOption(
        onSendProgress: (sent, total) {
          print("上传进度: ${(sent / total * 100).toStringAsFixed(2)}%");
        },
        aclModel: AclMode.publicRead, // 可访问权限
        override: true, // 覆盖已有文件
      ),
    );

    if (resp.statusCode == 200) {
      // 拼接访问 URL
      return "https://oss.bosschina.cn/$key";
    } else {
      print("上传失败，状态码: ${resp.statusCode}");
      return null;
    }
  } catch (e) {
    print("上传异常: $e");
    return null;
  }
}
