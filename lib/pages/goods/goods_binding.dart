import 'goods_logic.dart';
import 'package:get/get.dart';

class GoodsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoodsLogic());
  }
}
