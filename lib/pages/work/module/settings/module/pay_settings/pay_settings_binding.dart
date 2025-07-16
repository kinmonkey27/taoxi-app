import 'pay_settings_logic.dart';
import 'package:get/get.dart';

class PaySettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PaySettingsLogic());
  }
}
