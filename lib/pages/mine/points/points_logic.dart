import 'package:boss_im/api/user.dart';
import 'package:boss_im/models/point.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class PointsLogic extends GetxController {
  late final List<BaseListLogic<PointsModel>> tabLogics;
  var type = 'all'.obs;
  final tabList = [
    {'name': '全部', 'value': 'all'},
    {'name': '收入', 'value': 'in'},
    {'name': '支出', 'value': 'out'},
  ];
  @override
  void onInit() {
    tabLogics = List.generate(tabList.length, (index) {
      return BaseListLogic<PointsModel>(
        fetchData: (page, size) => getList(index, page, size),
      );
    });
    tabLogics[0].onRefresh();
    super.onInit();
  }

  Future<List<PointsModel>> getList(int index, int page, int size) async {
    try {
      type.value = tabList[index]['value']!;
      print(type.value);
      final List<dynamic> res = await getPointsList({
        'type': type.value,
        'page': page,
        'size': size,
      });
      print(res);
      return res.map((e) => PointsModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }
}
