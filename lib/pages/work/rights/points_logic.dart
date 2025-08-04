import 'package:boss_im/api/BT.dart';
import 'package:boss_im/api/alive.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/BT.dart';
import 'package:boss_im/models/alive.dart';
import 'package:get/get.dart';

class PointsLogic extends GetxController {
  final user = Get.find<UserLogic>();

  late final BaseListLogic<PointChangeModel> btbLogic;
  late final BaseListLogic<RightsModel> consumeLogic;
  late final BaseListLogic<RightsModel> bttLogic;

  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  var page = 1;
  var size = 10;

  @override
  void onInit() {
    btbLogic = BaseListLogic<PointChangeModel>(fetchData: getBTB);
    btbLogic.onRefresh();
    consumeLogic = BaseListLogic<RightsModel>(fetchData: getConsume);
    consumeLogic.onRefresh();
    bttLogic = BaseListLogic<RightsModel>(fetchData: getBTT);
    bttLogic.onRefresh();
    getBalance();
    user.getGrade();
    super.onInit();
  }

  Future<List<PointChangeModel>> getBTB(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getBTRecordList(params);
    return response.map((item) => PointChangeModel.fromJson(item)).toList();
  }

  Future<List<RightsModel>> getConsume(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getConsumeRecordList(params);
    return response.map((item) => RightsModel.fromJson(item)).toList();
  }

  Future<List<RightsModel>> getBTT(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getBTTRecordList(params);
    return response.map((item) => RightsModel.fromJson(item)).toList();
  }

  Future<List<dynamic>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    switch (user.index.value) {
      case 0:
        print(0);
        final List<dynamic> response = await getBTRecordList(params);
        return response.map((item) => PointChangeModel.fromJson(item)).toList();
      case 1:
        print(1);
        final List<dynamic> response = await getConsumeRecordList(params);
        print(response);
        return response.map((item) => RightsModel.fromJson(item)).toList();
      case 2:
        print(2);
        final List<dynamic> response = await getBTTRecordList(params);
        return response.map((item) => RightsModel.fromJson(item)).toList();
      default:
        print(3);
        return [];
    }
  }

  Future<void> getBalance() async {
    try {
      final data = await getAliveBalance();
      aliveBalanceModel.value = AliveBalanceModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }
}
