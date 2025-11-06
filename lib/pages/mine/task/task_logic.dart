import 'package:boss_im/getX/user_logic.dart';
import 'package:get/get.dart';

class TaskLogic extends GetxController {
  final user = Get.find<UserLogic>();

  @override
  void onInit() {
    user.getInfo();
    super.onInit();
  }
}
