import 'package:boss_im/api/partner.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/partner.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class EventsLogic extends GetxController {
  late final BaseListLogic<PartnerModel> baseLogic;
  final partnerModel = Rx<PartnerModel?>(null);
  int page = 1;
  int size = 10;
  @override
  void onInit() {
    baseLogic = BaseListLogic<PartnerModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<PartnerModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getLecturesList(params);
    return response.map((item) => PartnerModel.fromJson(item)).toList();
  }

  Future<void> getInfo(index, uuid) async {
    try {
      final data = await getLecturesDetail({'notice_uuid': uuid});
      partnerModel.value = PartnerModel.fromJson(data);
      await Get.toNamed(AppRoutes.eventsDetailPage);
    } catch (e) {
      print(e);
    }
  }
}
