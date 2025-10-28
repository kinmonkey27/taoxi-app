import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class ShopDetailLogic extends GetxController {
  final user = Get.find<UserLogic>();

  @override
  void onInit() {
    super.onInit();
  }

  void goBuy() {
    Get.toNamed(AppRoutes.orderCreatePage);
  }
}
