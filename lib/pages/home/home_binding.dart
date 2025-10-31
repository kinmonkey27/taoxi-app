import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:get/get.dart';
import 'home_logic.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(UserLogic());
    Get.put(DownloadLogic());
    Get.lazyPut(() => HomeLogic());
    Get.lazyPut(() => GoodsLogic());
  }
}
