import 'package:boss_im/pages/mine/goods_points/goods_points_logic.dart';

import 'order_points_logic.dart';
import 'package:get/get.dart';

class OrderPointsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OrderPointsLogic());
    Get.lazyPut(() => GoodsPointsLogic());
  }
}
