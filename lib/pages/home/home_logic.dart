import 'package:get/get.dart';

class HomeLogic extends GetxController {
  final index = 0.obs;

  switchTab(index) {
    this.index.value = index;
  }
}
