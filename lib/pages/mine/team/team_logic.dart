import 'package:boss_im/api/user.dart';
import 'package:boss_im/models/team.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class TeamLogic extends GetxController {
  late final BaseListLogic<TeamMemberModel> sonLogic;
  late final BaseListLogic<TeamMemberModel> grandsonLogic;

  final teamModel = Rx<TeamModel?>(null);
  final hasLoaded = {'son': false.obs, 'grandson': false.obs};

  @override
  void onInit() {
    sonLogic = BaseListLogic(fetchData: (p, s) => _getList('son', p, s));
    grandsonLogic =
        BaseListLogic(fetchData: (p, s) => _getList('grandson', p, s));

    // 默认加载直接成员
    loadTab('son');
    super.onInit();
  }

  /// 统一加载逻辑
  void loadTab(String type) {
    if (hasLoaded[type]?.value == true) return;
    if (type == 'son') {
      sonLogic.onRefresh();
    } else {
      grandsonLogic.onRefresh();
    }
    hasLoaded[type]?.value = true;
  }

  /// 获取团队数据
  Future<List<TeamMemberModel>> _getList(
      String type, int page, int size) async {
    try {
      final params = {'type': type, 'page': page, 'size': size};
      final res = await getTeamList(params);

      // 只初始化一次团队统计数据
      teamModel.value ??= TeamModel.fromJson(res);

      final list = (res['list'] as List)
          .map((e) => TeamMemberModel.fromJson(e))
          .toList();
      return list;
    } catch (e) {
      print('getList error: $e');
      return [];
    }
  }
}
