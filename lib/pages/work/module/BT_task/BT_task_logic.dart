import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/point.dart';
import 'package:boss_im/api/BT.dart';
import 'package:get/get.dart';

class BtTaskLogic extends GetxController {
  final user = Get.find<UserLogic>();
  final signList = <SignModel>[].obs;
  final count = 0.obs;
  final canDoSign = true.obs;
  final taskList = <TaskModel>[].obs;

  @override
  void onInit() {
    getSignInfo();
    getTask();
    super.onInit();
  }

  ///签到详情
  Future<void> getSignInfo() async {
    try {
      final response = await getBTSignInfo();
      final List<dynamic> arr = response['sign'];
      signList.value = arr.map((item) => SignModel.fromJson(item)).toList();
      count.value = response['todayBtNum'];
      canDoSign.value = response['canDoSign'];
      print('getSignInfo');
    } catch (e) {
      print(e);
    }
  }

  Future<void> getTask() async {
    try {
      final List<dynamic> response = await getTaskList();
      taskList.value =
          response.map((item) => TaskModel.fromJson(item)).toList();
    } catch (e) {
      print(e);
    }
  }

  ///当日签到
  Future<void> finishSign() async {
    try {
      await updateSign();
      await getSignInfo();
      await user.getGrade();
      ToastTitle.showToast(
          'signInSuccessAndReward'.trArgs([count.value.toString()]));
    } catch (e) {
      print(e);
    }
  }
}
