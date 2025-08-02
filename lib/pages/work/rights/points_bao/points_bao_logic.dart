import 'package:boss_im/api/alive.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/alive.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PointsBaoLogic extends GetxController {
  var list = <AliveModel>[].obs;
  final aliveInfoModel = Rx<AliveInfoModel?>(null);
  final finishKey = GlobalKey<FormState>();
  var amount = TextEditingController().obs;

  var page = 1;
  var size = 10;
  var type = 0.obs;

  @override
  void onInit() {
    getInfo();
    refreshData();
    super.onInit();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
      };
      final List<dynamic> response = await getAliveList(params);
      final List<AliveModel> newData =
          response.map((item) => AliveModel.fromJson(item)).toList();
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
      final data = await getAliveInfo();
      aliveInfoModel.value = AliveInfoModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> getAliveTrade(password) async {
    try {
      var params = {'num': amount.value.text, 'secure_password': password};
      type.value == 0 ? await getRemove(params) : await getDeposit(params);
      ToastTitle.showToast('${type.value == 0 ? '转出' : '存入'}成功');
      Get.back();
      Get.back();
    } catch (e) {
      print("Error loading data: $e");
    }
  }
}
