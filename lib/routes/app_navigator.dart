import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class AppNavigator {
  AppNavigator._();
  static void startLogin() {
    Get.offAllNamed(AppRoutes.loginPage);
  }

  static void startMain() {
    Get.offAllNamed(AppRoutes.home);
  }
}
