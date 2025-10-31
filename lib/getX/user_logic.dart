import 'package:boss_im/api/commission.dart';
import 'package:boss_im/api/user.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/models/org.dart';
import 'package:boss_im/models/user.dart';

class UserLogic extends GetxController {
  final userModel = Rx<UserModel?>(null);
  // var index = 0.obs; //选项
  var payType = 0.obs;

  @override
  void onInit() {
    // getInfo();
    super.onInit();
  }

  ///用户详情
  Future<void> getInfo() async {
    try {
      final data = await getUserInfo();
      userModel.value = UserModel.fromJson(data);
    } catch (e) {
      print(e);
    }
  }

  void logout() {
    SpUtil.putBool('loginState', false);
    SpUtil.remove('token');
    AppNavigator.startLogin();
  }
}
