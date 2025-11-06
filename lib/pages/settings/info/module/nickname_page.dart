import 'package:boss_im/widget/button.dart';
import '../info_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NicknamePage extends StatelessWidget {
  final logic = Get.find<InfoLogic>();

  NicknamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('settings.nickname'.tr),
        actions: <Widget>[
          SaveButton(
            text: 'btn.save'.tr,
            onPressed: logic.confirm,
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 4.h),
        margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: TextFormField(
          controller: logic.nickName,
          decoration: const InputDecoration(border: InputBorder.none),
        ),
      ),
    );
  }
}
