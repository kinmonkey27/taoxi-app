import 'info_logic.dart';
import 'package:get/get.dart';

class InfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(InfoLogic());
    // Get.lazyPut(() => InfoLogic());
  }
}
