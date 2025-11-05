import 'goods_points_logic.dart';
import 'package:get/get.dart';

class GoodsPointsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoodsPointsLogic());
  }
}
