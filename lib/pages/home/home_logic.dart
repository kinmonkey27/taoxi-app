import 'package:boss_im/widget/dialog.dart';
import 'package:get/get.dart';

class HomeLogic extends GetxController {
  final index = 0.obs;

  @override
  void onInit() {
    versionDialog();
    super.onInit();
  }

  switchTab(index) {
    this.index.value = index;
  }
}
