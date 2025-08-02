import 'BT_task_logic.dart';
import 'package:get/get.dart';

class BtTaskBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BtTaskLogic());
  }
}
