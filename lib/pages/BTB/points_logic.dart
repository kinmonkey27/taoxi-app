import 'package:boss_im/api/BT.dart';
import 'package:boss_im/models/BT.dart';
import 'package:get/get.dart';

class PointsLogic extends GetxController {
  var list = <PointChangeModel>[].obs;
  var page = 1;
  var size = 10;
  var type = 'all'.obs;
  @override
  void onInit() {
    super.onInit();
    getList();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
        'change_type': type.value,
      };

      final List<dynamic> response = await getBTRecordList(params);
      final List<PointChangeModel> newData =
          response.map((item) => PointChangeModel.fromJson(item)).toList();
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
