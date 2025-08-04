import 'package:boss_im/api/commission.dart';
import 'package:boss_im/routes/app_navigator.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';
import 'package:boss_im/api/settings.dart';
import 'package:boss_im/models/org.dart';
import 'package:boss_im/models/user.dart';

class UserLogic extends GetxController {
  final userModel = Rx<UserModel?>(null);
  final infoModel = Rx<OrgInfoModel?>(null);
  final gradeInfoModel = Rx<GradeInfoModel?>(null);
  var swiperData = <GradeModel>[].obs;
  var index = 0.obs; //选项
  var payType = 0.obs;
  var gradeIndex = 0.obs;

  @override
  void onInit() {
    var loginState = SpUtil.getBool('loginState');
    if (loginState == true) {
      getInfo();
      getGrade();
    }
    super.onInit();
  }

  ///用户详情
  Future<void> getInfo() async {
    try {
      final data = await getUserInfo();
      print(12111);
      // print(data);
      userModel.value = UserModel.fromJson(data);
      // print('测试登录');
    } catch (e) {
      print(e);
    }
  }

  ///企业等级列表
  Future<void> getGradeData() async {
    try {
      final List<dynamic> data = await getGradeList({'type': 'PERSONAL'});
      swiperData.value = data
          .map((item) => GradeModel.fromJson(item))
          .where((item) => item.uuid >= infoModel.value!.gradeUuid)
          .toList();
    } catch (e) {
      print(e);
    }
  }

  ///个人企业详情
  Future<void> getGrade() async {
    try {
      final data = await getUserGrade();
      infoModel.value = OrgInfoModel.fromJson(data);
      print(112);
    } catch (e) {
      print('错了$e');
    }
  }

  ///切换等级详情
  Future<void> changeGrade(gradeUuid) async {
    try {
      final data = await getGradeInfo({
        'grade_uuid': gradeUuid,
        'org_uuid': infoModel.value!.orgUuid,
      });
      gradeInfoModel.value = GradeInfoModel.fromJson(data);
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
