import 'package:boss_im/api/common.dart';
import 'package:boss_im/api/settings.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

class AvatarPage extends StatefulWidget {
  const AvatarPage({super.key});

  @override
  State<AvatarPage> createState() => _AvatarPageState();
}

class _AvatarPageState extends State<AvatarPage> {
  final user = Get.find<UserLogic>();
  bool isLoading = false;
  final ImagePicker picker = ImagePicker();
  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        File imageFile = File(pickedFile.path);
        int fileSize = await imageFile.length();
        setState(() {
          isLoading = true;
        });
        if (fileSize > 5 * 1024 * 1024) {
          var compressedFile = await testCompressAndGetFile(imageFile,
              '${imageFile.path.replaceAll('.jpg', '')}_compressed.jpg');
          await updateImg(compressedFile); // 使用压缩后的文件上传
          setState(() {
            Get.back();
            isLoading = false;
          });
        } else {
          await updateAvatar(imageFile);
          setState(() {
            Get.back();
            isLoading = false;
          });
        }
      }
    } catch (e) {
      setState(() {
        isLoading = false; // 出现错误时也结束加载
      });
      print(e);
    }
  }

// 假设返回的是XFile的情况下的处理方式
  Future<File> testCompressAndGetFile(File file, String targetPath) async {
    var xResult = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 60, // 根据需要调整质量
    );
    if (xResult == null) throw Exception("压缩失败");
    // 转换XFile到File
    File resultFile = File(xResult.path);
    return resultFile;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: const Text('个人头像'),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                builder: (BuildContext context) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xffffffff),
                    ),
                    height: 200.h,
                    child: SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ListTile(
                            title: const Center(child: Text('拍照')),
                            onTap: () {
                              Navigator.pop(context);
                              _pickImage(ImageSource.camera);
                            },
                          ),
                          const Divider(
                            height: 0,
                            thickness: 0.4,
                            color: Color(0xffcccccc),
                          ),
                          ListTile(
                            title: const Center(child: Text('从手机相册选择')),
                            onTap: () {
                              Navigator.pop(context);
                              _pickImage(ImageSource.gallery);
                            },
                          ),
                          Container(color: Color(0xfff2f3f7), height: 8.h),
                          Expanded(
                            child: ListTile(
                              title:
                                  const Text('取消', textAlign: TextAlign.center),
                              onTap: () {
                                Navigator.pop(context);
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            icon: const Icon(Icons.more_horiz),
            iconSize: 30,
          ),
        ],
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Obx(() {
              return AspectRatio(
                aspectRatio: 1,
                child: Image.network(
                  user.userModel.value!.avatar,
                  fit: BoxFit.cover,
                ),
              );
            }),
            if (isLoading) CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
