import 'package:boss_im/api/user.dart';
import 'package:boss_im/models/point.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class PointsLogic extends GetxController {
  late final BaseListLogic<PointsModel> allLogic;
  late final BaseListLogic<PointsModel> inLogic;
  late final BaseListLogic<PointsModel> outLogic;

  var type = 'all'.obs;

  @override
  void onInit() {
    allLogic = BaseListLogic(fetchData: (p, s) => getList('all', p, s));
    inLogic = BaseListLogic(fetchData: (p, s) => getList('in', p, s));
    outLogic = BaseListLogic(fetchData: (p, s) => getList('out', p, s));
    allLogic.onRefresh();
    super.onInit();
  }

  Future<List<PointsModel>> getList(String type, int page, int size) async {
    try {
      final params = {'type': type, 'page': page, 'size': size};
      final res = await getPointsList(params);
      return res
          .map<PointsModel>((item) => PointsModel.fromJson(item))
          .toList();
    } catch (e) {
      print('getList error: $e');
      return [];
    }
  }
}
