import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/pages/business/business_logic.dart';
import 'package:boss_im/pages/tribe/tribe_logic.dart';
import 'package:get/get.dart';
import 'home_logic.dart';
import 'package:boss_im/pages/boss/boss_logic.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(UserLogic());
    Get.put(DownloadLogic());
    Get.lazyPut(() => HomeLogic());
    Get.lazyPut(() => BossLogic());
    Get.lazyPut(() => BusinessLogic());
    Get.lazyPut(() => TribeLogic());
  }
}
