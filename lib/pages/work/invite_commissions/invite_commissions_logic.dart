import 'package:boss_im/api/commission.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/commission.dart';
import 'package:get/get.dart';

class InviteCommissionsLogic extends GetxController {
  late final BaseListLogic<InviteCommissionsModel> baseLogic;
  int page = 1;
  int size = 10;
  @override
  void onInit() {
    baseLogic = BaseListLogic<InviteCommissionsModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<InviteCommissionsModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getInviteList(params);
    return response
        .map((item) => InviteCommissionsModel.fromJson(item))
        .toList();
  }
}
