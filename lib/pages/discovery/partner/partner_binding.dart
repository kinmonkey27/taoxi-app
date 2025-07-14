import 'partner_logic.dart';
import 'package:get/get.dart';

class PartnerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PartnerLogic());
  }
}
