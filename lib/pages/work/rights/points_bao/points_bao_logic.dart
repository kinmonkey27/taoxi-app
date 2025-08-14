import 'package:boss_im/api/alive.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/alive.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PointsBaoLogic extends GetxController {
  late final BaseListLogic<AliveModel> baseLogic;
  final aliveInfoModel = Rx<AliveInfoModel?>(null);
  final finishKey = GlobalKey<FormState>();
  var amount = TextEditingController().obs;
  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  var page = 1;
  var size = 10;
  var type = 0.obs;
  @override
  void onInit() {
    baseLogic = BaseListLogic<AliveModel>(fetchData: getList);
    baseLogic.onRefresh();
    getInfo();
    super.onInit();
  }

  Future<List<AliveModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getAliveList(params);
    return response.map((item) => AliveModel.fromJson(item)).toList();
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

  Future<void> getBalance() async {
    try {
      final data = await getAliveBalance();
      aliveBalanceModel.value = AliveBalanceModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }
}
