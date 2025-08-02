import 'points_consume_logic.dart';
import 'package:get/get.dart';

class PointsConsumeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointsConsumeLogic());
  }
}
