import 'package:boss_im/api/commission.dart';
import 'package:boss_im/models/commission.dart';
import 'package:get/get.dart';

class InviteCommissionsLogic extends GetxController {
  var data = <InviteCommissionsModel>[].obs;
  int page = 1;
  int size = 10;
  @override
  void onInit() {
    super.onInit();
    getList();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final List<dynamic> response =
          await getInviteList({'page': page, 'size': size});
      final List<InviteCommissionsModel> newData = response
          .map((item) => InviteCommissionsModel.fromJson(item))
          .toList();
      if (isRefresh) {
        data.value = newData;
      } else {
        data.addAll(newData);
      }
      page++;
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
