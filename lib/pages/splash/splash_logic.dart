import 'package:boss_im/components/agreeDialog.dart';
import 'package:get/get.dart';

class SplashLogic extends GetxController {
  @override
  void onReady() {
    next();
    super.onReady();
  }

  void next() async {
    await Future.delayed(const Duration(milliseconds: 100));
    AgreementDialog.checkNavigate();
  }
}
