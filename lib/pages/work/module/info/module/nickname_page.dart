import 'package:boss_im/api/settings.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NicknamePage extends StatefulWidget {
  const NicknamePage({super.key});

  @override
  State<NicknamePage> createState() => _NicknamePageState();
}

class _NicknamePageState extends State<NicknamePage> {
  final user = Get.find<UserLogic>();

  final TextEditingController nickName = TextEditingController();
  Future<void> update() async {
    try {
      await updateNickname({"nickname": nickName.text});
      Get.back();
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    nickName.text = user.userModel.value!.nickname;
  }

  @override
  void dispose() {
    nickName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: const Text('名字'),
        actions: <Widget>[
          SaveButton(
            text: '保存',
            onPressed: update,
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 16.h), // 调整内边距
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            color: const Color(0xffffffff),
            borderRadius: BorderRadius.circular(8.r)),
        child: TextField(
          controller: nickName,
          decoration: const InputDecoration(border: InputBorder.none),
        ),
      ),
    );
  }
}
