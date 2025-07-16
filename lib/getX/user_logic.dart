import 'package:boss_im/api/commission.dart';
import 'package:boss_im/api/shop.dart';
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
  var shopToken = '14114114wdqwqeq'.obs;

  @override
  void onInit() {
    getInfo();
    getGrade();
    getShopInfo();
    super.onInit();
  }

  Future<void> getShopInfo() async {
    String? token = SpUtil.getString('token');
    print(token);
    try {
      final data = await shopInfo({'remoteToken': token});
      print(data);
    } catch (e) {
      print(e);
    }
  }

  ///用户详情
  Future<void> getInfo() async {
    try {
      final data = await getUserInfo();
      print(data);
      userModel.value = UserModel.fromJson(data);
      print('测试登录');
    } catch (e) {
      print(e);
    }
  }

  ///个人企业详情
  Future<void> getGrade() async {
    try {
      final data = await getUserGrade();
      infoModel.value = OrgInfoModel.fromJson(data);
      infoModel.refresh();
    } catch (e) {
      print('错了');
      print(e);
    }
  }

  ///企业等级列表
  Future<void> getGradeData(String orgType) async {
    try {
      final List<dynamic> data = await getGradeList({'type': orgType});
      swiperData.value = data
          .map((item) => GradeModel.fromJson(item))
          .where((item) => item.uuid >= infoModel.value!.gradeUuid)
          .toList();
    } catch (e) {
      print(e);
    }
  }

  ///切换等级详情
  Future<void> changeGrade(gradeUuid, orgUuid) async {
    try {
      final data = await getGradeInfo({
        'grade_uuid': gradeUuid,
        'org_uuid': orgUuid,
      });
      print(data);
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
