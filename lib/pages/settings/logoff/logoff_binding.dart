import 'logoff_logic.dart';
import 'package:get/get.dart';

class LogoffBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LogoffLogic());
  }
}
