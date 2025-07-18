import 'package:boss_im/components/button.dart';
import 'package:boss_im/pages/work/module/info/info_logic.dart';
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
        backgroundColor: Color(0xffffffff),
        title: Text('nickname'.tr),
        actions: <Widget>[
          SaveButton(
            text: 'save'.tr,
            onPressed: logic.updateInfo,
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 16.h), // 调整内边距
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            color: const Color(0xffffffff),
            borderRadius: BorderRadius.circular(8.r)),
        child: TextFormField(
          decoration: const InputDecoration(border: InputBorder.none),
          onChanged: (value) => logic.nickName.value = value,
          initialValue: logic.nickName.value,
        ),
      ),
    );
  }
}
