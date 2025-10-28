import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class OrderCreateLogic extends GetxController {
  final user = Get.find<UserLogic>();

  /// 当前选中的支付方式索引
  final selectedIndex = 0.obs;

  /// 支付方式列表
  final payList = [
    {'icon': 'pay_wechat', 'name': '微信支付'},
    {'icon': 'pay_ali', 'name': '支付宝支付'},
  ].obs;

  goResult() {
    Get.toNamed(AppRoutes.orderResultPage);
  }
}
