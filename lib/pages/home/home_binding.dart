import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:get/get.dart';
import 'home_logic.dart';
import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:boss_im/pages/BTB/points_logic.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DownloadLogic());
    Get.put(UserLogic());
    Get.lazyPut(() => HomeLogic());
    Get.lazyPut(() => BossLogic());
    Get.lazyPut(() => PointsLogic());
  }
}
