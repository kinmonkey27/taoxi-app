import 'dart:ui';
import 'package:boss_im/api/user.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MemberLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final grade = ''.obs;
  final monthModel = Rx<MonthModel?>(null);
  final serveList = <Map<String, dynamic>>[].obs;

  Map<String, dynamic> gradeInfo() {
    switch (grade.value) {
      case 'V1':
        return {
          'color_01': const Color(0xff6A8CE4),
          'color_02': const Color(0xff324169),
          'color_03': const Color(0xff294989),
          'color_04': const Color(0xff7599DC),
        };
      case 'V2':
        return {
          'color_01': const Color(0xff534C83),
          'color_02': const Color(0xff3A3463),
          'color_03': const Color(0xff262A3B),
          'color_04': const Color(0xff746BA8),
        };
      case 'V3':
        return {
          'color_01': const Color(0xff555A7C),
          'color_02': const Color(0xff3C3F53),
          'color_03': const Color(0xff262A3B),
          'color_04': const Color(0xff494E70),
        };
      case 'V4':
        return {
          'color_01': const Color(0xff5A4010),
          'color_02': const Color(0xff533700),
          'color_03': const Color(0xff4D3200),
          'color_04': const Color(0xff946103),
        };
      case 'V5':
        return {
          'color_01': const Color(0xff2F2E2F),
          'color_02': const Color(0xff323232),
          'color_03': const Color(0xff808080),
          'color_04': const Color(0xff1E1E1E),
        };
      default:
        return {};
    }
  }

  @override
  void onInit() {
    super.onInit();
    getInfo();
    updateServeList();
  }

  Future<void> getInfo() async {
    try {
      final data = await getMonthData();
      monthModel.value = MonthModel.fromJson(data);
    } catch (e) {
      print(e);
    }
  }

  void updateServeList() async {
    user.getInfo();
    grade.value = user.userModel.value!.grade.titleCode;
    serveList.assignAll([
      {'icon': 'member_${grade.value}_serve_01', 'name': '运营指导'.tr},
      {'icon': 'member_${grade.value}_serve_02', 'name': '推广扶持'.tr},
      {'icon': 'member_${grade.value}_serve_03', 'name': '登机徽章'.tr},
      {'icon': 'member_${grade.value}_serve_04', 'name': '精英拓展'.tr},
      {'icon': 'member_${grade.value}_serve_05', 'name': '福利超多'.tr},
      {'icon': 'member_${grade.value}_serve_06', 'name': '优惠独享'.tr},
    ]);
  }
}
