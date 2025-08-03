import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/partner.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:boss_im/api/partner.dart';

class BossLogic extends GetxController {
  late final BaseListLogic<PartnerModel> baseLogic;
  final partnerModel = Rx<PartnerModel?>(null);
  int page = 1;
  int size = 10;
  final unreadTotal = 0.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    baseLogic = BaseListLogic<PartnerModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<PartnerModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    var response = await getNoticeList(params);
    unreadTotal.value = response['no_read_num'];
    final List<dynamic> data = response['list'];
    return data.map((item) => PartnerModel.fromJson(item)).toList();
  }

  Future<void> getDetail(uuid) async {
    try {
      final data = await getNoticeDetail({'notice_uuid': uuid});
      partnerModel.value = PartnerModel.fromJson(data);
      await Get.toNamed(AppRoutes.bulletinDetailPage);
      baseLogic.onRefresh();
    } catch (e) {
      print(e);
    }
  }
}
