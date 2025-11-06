import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/image_view.dart';
import '../info_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

class AvatarPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<InfoLogic>();

  AvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('settings.avatar'.tr),
        actions: <Widget>[
          menu(),
        ],
      ),
      body: Center(
        child: Obx(() {
          return AspectRatio(
            aspectRatio: 1,
            child: Image.network(logic.avatar.value, fit: BoxFit.cover),
          );
        }),
      ),
    );
  }

  Widget menu() {
    return IconButton(
      onPressed: () {
        Get.bottomSheet(
          SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title:
                      Text('action.takePhoto'.tr, textAlign: TextAlign.center),
                  onTap: () async {
                    Get.back();
                    logic.avatar.value =
                        await pickImage(ImageSource.camera) ?? '';
                    logic.confirm();
                  },
                ),
                const DividerLine(),
                ListTile(
                  title: Text('action.chooseFromGallery'.tr,
                      textAlign: TextAlign.center),
                  onTap: () async {
                    Get.back();
                    logic.avatar.value =
                        await pickImage(ImageSource.gallery) ?? '';
                    logic.confirm();
                  },
                ),
                Container(color: const Color(0xfff2f3f7), height: 8.h),
                ListTile(
                  title: Text('btn.cancel'.tr, textAlign: TextAlign.center),
                  onTap: Get.back,
                ),
              ],
            ),
          ),
          isScrollControlled: false, // 是否可滚动
          backgroundColor: Colors.white, // 背景透明，保留圆角
        );
      },
      icon: Icon(Icons.more_horiz, size: 26.w),
    );
  }
}
