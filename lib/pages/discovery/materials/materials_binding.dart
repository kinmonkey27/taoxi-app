import 'materials_logic.dart';
import 'package:get/get.dart';

class MaterialsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MaterialsLogic());
  }
}
