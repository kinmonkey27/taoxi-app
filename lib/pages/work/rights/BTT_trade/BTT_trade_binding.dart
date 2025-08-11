import 'BTT_trade_logic.dart';
import 'package:get/get.dart';

class BttTradeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BttTradeLogic());
  }
}
