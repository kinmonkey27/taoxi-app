import 'dart:ui';

import 'package:boss_im/getX/user_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MemberLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final grade = 'V1'.obs;
  final serveList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    updateServeList();
  }

  void updateServeList() {
    serveList.assignAll([
      {'icon': 'member_${grade.value}_serve_01', 'name': '运营指导'.tr},
      {'icon': 'member_${grade.value}_serve_02', 'name': '推广扶持'.tr},
      {'icon': 'member_${grade.value}_serve_03', 'name': '登机徽章'.tr},
      {'icon': 'member_${grade.value}_serve_04', 'name': '精英拓展'.tr},
      {'icon': 'member_${grade.value}_serve_05', 'name': '福利超多'.tr},
      {'icon': 'member_${grade.value}_serve_06', 'name': '优惠独享'.tr},
    ]);
  }

  Map<String, dynamic> gradeInfo() {
    switch (grade.value) {
      case 'V1':
        return {
          'Color_01': const Color(0xff6A8CE4),
          'color_02': const Color(0xff324169),
        };
      case 'V2':
        return {
          'Color_01': const Color(0xff534C83),
          'color_02': const Color(0xff3A3463),
        };
      case 'V3':
        return {
          'Color_01': const Color(0xff555A7C),
          'color_02': const Color(0xff3C3F53),
        };
      case 'V4':
        return {
          'Color_01': const Color(0xff5A4010),
          'color_02': const Color(0xff533700),
        };
      case 'V5':
        return {
          'Color_01': const Color(0xff2F2E2F),
          'color_02': const Color(0xff323232),
        };
      default:
        return {
          'Color_01': Colors.white,
          'color_02': Colors.white,
        };
    }
  }
}
