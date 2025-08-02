import 'protocol_logic.dart';
import 'package:get/get.dart';

class ProtocolBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProtocolLogic());
  }
}
