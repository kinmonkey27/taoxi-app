import 'points_trade_logic.dart';
import 'package:get/get.dart';

class PointsTradeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PointsTradeLogic());
  }
}
