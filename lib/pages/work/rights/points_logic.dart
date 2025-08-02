import 'package:boss_im/api/BT.dart';
import 'package:boss_im/api/alive.dart';
import 'package:boss_im/api/business.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/BT.dart';
import 'package:boss_im/models/alive.dart';
import 'package:get/get.dart';

class PointsLogic extends GetxController {
  final user = Get.find<UserLogic>();
  var list = <dynamic>[].obs;
  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  var page = 1;
  var size = 10;

  @override
  void onInit() {
    super.onInit();
    getList();
    getBalance();
  }

  Future<void> getBalance() async {
    try {
      final data = await getAliveBalance();
      aliveBalanceModel.value = AliveBalanceModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    late List<dynamic> newData;
    try {
      final Map<String, dynamic> params = {'page': page, 'size': size};
      switch (user.index.value) {
        case 0:
          print(0);
          final List<dynamic> response = await getBTRecordList(params);
          newData =
              response.map((item) => PointChangeModel.fromJson(item)).toList();
          break;
        case 1:
          print(1);
          final List<dynamic> response = await getConsumeRecordList(params);
          print(response);
          newData = response.map((item) => RightsModel.fromJson(item)).toList();
          break;
        case 2:
          print(2);
          final List<dynamic> response = await getBTTRecordList(params);
          newData = response.map((item) => RightsModel.fromJson(item)).toList();
          break;
        default:
          print(3);
          return;
      }

      if (isRefresh) {
        list.value = newData;
      } else {
        list.addAll(newData);
      }
      page++;
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
