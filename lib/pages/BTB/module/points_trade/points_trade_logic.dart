import 'package:boss_im/api/BT.dart';
import 'package:boss_im/api/org.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/BT.dart';
import 'package:boss_im/models/org.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

final user = Get.find<UserLogic>();

class PointsTradeLogic extends GetxController {
  var id = TextEditingController().obs;
  var amount = TextEditingController().obs;
  final tradeModel = Rx<TradeModel?>(null);
  var premium = 0.00.obs;
  var total = 0.00.obs;
  var name = ''.obs;
  var avatar = ''.obs;
  final finishKey = GlobalKey<FormState>();
  var list = <OrgModel>[].obs;
  var page = 1;
  var size = 10;

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
      };
      final List<dynamic> response = await getFriendList(params);
      print(response);
      final List<OrgModel> newData =
          response.map((item) => OrgModel.fromJson(item)).toList();
      if (isRefresh) {
        list.value = newData;
      } else {
        list.addAll(newData);
      }
      page++;
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }

  Future<void> getInfo() async {
    try {
      final data = await getTransferPremium();
      tradeModel.value = TradeModel.fromJson(data);
    } catch (e) {
      print('Error fetching premium data: $e');
    }
  }

  Future<void> getUser() async {
    try {
      final data = await searchUser({'number_id': id.value.text});
      name.value = data['title'];
      avatar.value = data['avatar'];
    } catch (e) {
      print('Error fetching premium data: $e');
    }
  }

  Future<void> transfer(password) async {
    await updateTransfer({
      'number_id': id.value.text,
      'number': amount.value.text,
      'fee_amount': premium.value,
      'secure_password': password,
      'org_uuid': user.infoModel.value!.orgUuid,
    });
    ToastTitle.showToast('transferSuccess'.tr);
    Get.back();
  }
}
