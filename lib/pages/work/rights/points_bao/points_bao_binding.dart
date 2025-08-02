import 'points_bao_logic.dart';
import 'package:get/get.dart';

class PointsBaoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointsBaoLogic());
  }
}
