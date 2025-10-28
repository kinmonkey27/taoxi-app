import 'team_logic.dart';
import 'package:get/get.dart';

class TeamBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TeamLogic());
  }
}
