import 'points_logic.dart';
import 'package:get/get.dart';

class PointsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointsLogic());
  }
}
