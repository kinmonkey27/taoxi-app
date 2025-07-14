import 'package:boss_im/api/partner.dart';
import 'package:boss_im/models/partner.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class EventsLogic extends GetxController {
  var list = <PartnerModel>[].obs;
  final partnerModel = Rx<PartnerModel?>(null);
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
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
      };
      final List<dynamic> response = await getLecturesList(params);
      final List<PartnerModel> newData =
          response.map((item) => PartnerModel.fromJson(item)).toList();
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

  Future<void> getInfo(index, uuid) async {
    try {
      final data = await getLecturesDetail({'notice_uuid': uuid});
      partnerModel.value = PartnerModel.fromJson(data);
      await Get.toNamed(AppRoutes.eventsDetailPage);
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
