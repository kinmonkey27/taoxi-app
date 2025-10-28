import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/widget/divider.dart';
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
        backgroundColor: Color(0xffffffff),
        title: Text('personalAvatar'.tr),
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
                    height: 180.h,
                    child: SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ListTile(
                            contentPadding: EdgeInsets.symmetric(vertical: 2.h),
                            title: Center(
                                child: Text(
                              'takePhoto'.tr,
                            )),
                            onTap: () {
                              Navigator.pop(context);
                              logic.pickImage(ImageSource.camera);
                            },
                          ),
                          DividerLine(),
                          ListTile(
                            contentPadding: EdgeInsets.symmetric(vertical: 2.h),
                            title: Center(child: Text('selectFromGallery'.tr)),
                            onTap: () {
                              Navigator.pop(context);
                              logic.pickImage(ImageSource.gallery);
                            },
                          ),
                          Container(color: Color(0xfff2f3f7), height: 8.h),
                          Expanded(
                            child: ListTile(
                              title: Text('cancel'.tr,
                                  textAlign: TextAlign.center),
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
            if (logic.isLoading.value) CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
