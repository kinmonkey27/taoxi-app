import 'package:boss_im/api/alive.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/alive.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PointsBaoLogic extends GetxController {
  var list = <AliveModel>[].obs;
  final aliveInfoModel = Rx<AliveInfoModel?>(null);
  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  final finishKey = GlobalKey<FormState>();
  var amount = TextEditingController().obs;

  var page = 1;
  var size = 10;
  var type = 0.obs;

  @override
  void onInit() {
    getInfo();
    refreshData();
    getBalance();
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
    var params = {'num': amount.value.text, 'secure_password': password};
    type.value == 0 ? await getRemove(params) : await getDeposit(params);
    ToastTitle.showToast(
      'success'.trArgs([type.value == 0 ? 'transferOut'.tr : 'deposit'.tr]),
    );
    Get.back();
  }

  Future<void> getBalance() async {
    try {
      final data = await getAliveBalance();
      aliveBalanceModel.value = AliveBalanceModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }
}
