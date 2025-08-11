import 'package:boss_im/api/BT.dart';
import 'package:boss_im/api/alive.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/alive.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PointsConsumeLogic extends GetxController {
  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  final consumeKey = GlobalKey<FormState>();
  var amount = TextEditingController().obs;
  var consume = '0'.obs;

  @override
  void onInit() {
    super.onInit();
    getBalance();
  }

  Future<void> getRate() async {
    try {
      final text = amount.value.text.trim();
      final value = text.isEmpty ? "0" : text;
      final data = await getRMBRate({'currency': 'CNY', 'value': value});
      consume.value = (data['CNY'] ?? 0).toString();
    } catch (e) {
      consume.value = '0.00';
    }
  }

  Future<void> changeBTB() async {
    if (amount.value.text.isEmpty) return ToastTitle.showToast('数值不能为空');
    try {
      await getChangeBTB({'num': amount.value.text});
      consumeDialog('${amount.value.text} BTB', '${consume.value}个消费金');
      amount.value.text = '';
      consume.value = '0';
      getBalance();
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
