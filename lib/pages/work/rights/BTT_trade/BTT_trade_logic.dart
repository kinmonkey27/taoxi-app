import 'package:boss_im/api/BT.dart';
import 'package:boss_im/api/org.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/org.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

class BttTradeLogic extends GetxController {
  late final BaseListLogic<OrgModel> baseLogic;
  final user = Get.find<UserLogic>();

  var id = TextEditingController().obs;
  var amount = TextEditingController().obs;
  var premium = 0.00.obs;
  var total = 0.00.obs;
  var name = ''.obs;
  var avatar = ''.obs;
  final finishKey = GlobalKey<FormState>();
  var list = <OrgModel>[].obs;
  var page = 1;
  var size = 10;
  var rate = 0.0.obs;
  @override
  void onInit() {
    baseLogic = BaseListLogic<OrgModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<OrgModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getFriendList(params);
    return response.map((item) => OrgModel.fromJson(item)).toList();
  }

  Future<void> getInfo() async {
    try {
      final data = await getTradeRate();
      print(data);
      rate.value = data['rate'];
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
    print(amount.value);
    print(id.value.text);

    try {
      await tradeBtt({
        'number_id': id.value.text,
        'number': amount.value.text,
        'fee_amount': premium.value,
        'secure_password': password,
        'org_uuid': user.infoModel.value!.orgUuid,
      });
      ToastTitle.showToast('转账成功');
      Get.back();
    } catch (e) {
      print('Error fetching premium data: $e');
    }
  }
}
