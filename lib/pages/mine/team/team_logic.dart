import 'package:boss_im/api/user.dart';
import 'package:boss_im/models/team.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class TeamLogic extends GetxController {
  late final BaseListLogic<TeamMemberModel> baseLogic;

  final teamModel = Rx<TeamModel?>(null);
  final tabList = [
    {'name': '直接成员', 'value': 'son'},
    {'name': '间接成员', 'value': 'grandson'},
  ];
  final type = ''.obs;
  @override
  void onInit() {
    baseLogic = BaseListLogic<TeamMemberModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<TeamMemberModel>> getList(int page, int size) async {
    try {
      final res = await getTeamList({
        'type': type.value,
        'page': page,
        'size': size,
      });
      print(res);
      teamModel.value = TeamModel.fromJson(res);
      final List<dynamic> list = res['list'];
      return list.map((e) => TeamMemberModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }
}
