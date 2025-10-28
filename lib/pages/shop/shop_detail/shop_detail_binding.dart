import 'shop_detail_logic.dart';
import 'package:get/get.dart';

class ShopDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShopDetailLogic());
  }
}
