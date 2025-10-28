import 'shop_points_logic.dart';
import 'package:get/get.dart';

class ShopPointsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShopPointsLogic());
  }
}
