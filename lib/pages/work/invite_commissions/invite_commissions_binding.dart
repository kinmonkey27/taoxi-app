import 'invite_commissions_logic.dart';
import 'package:get/get.dart';

class InviteCommissionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => InviteCommissionsLogic());
  }
}
