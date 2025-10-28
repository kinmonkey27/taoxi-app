import 'order_create_logic.dart';
import 'package:get/get.dart';

class OrderCreateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OrderCreateLogic());
  }
}
