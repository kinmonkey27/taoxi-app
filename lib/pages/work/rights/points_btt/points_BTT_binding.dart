import 'points_BTT_logic.dart';
import 'package:get/get.dart';

class PointsBttBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointsBttLogic());
  }
}
