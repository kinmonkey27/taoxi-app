import 'package:boss_im/models/partner.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:boss_im/api/partner.dart';

class BossLogic extends GetxController {
  var list = <PartnerModel>[].obs;
  final partnerModel = Rx<PartnerModel?>(null);
  int page = 1;
  int size = 10;
  final unreadTotal = 0.obs;

  var isLoading = true.obs;

  @override
  void onInit() {
    getList();
    super.onInit();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
      };
      var response = await getNoticeList(params);
      final List<dynamic> data = response['list'];
      unreadTotal.value = response['no_read_num'];
      final List<PartnerModel> newData =
          data.map((item) => PartnerModel.fromJson(item)).toList();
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

  Future<void> getDetail(uuid) async {
    try {
      final data = await getNoticeDetail({'notice_uuid': uuid});
      partnerModel.value = PartnerModel.fromJson(data);
      await Get.toNamed(AppRoutes.bulletinDetailPage);
      await refreshData();
    } catch (e) {
      print(e);
    }
  }
}
