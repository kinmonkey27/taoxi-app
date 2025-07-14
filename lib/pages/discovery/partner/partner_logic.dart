import 'package:boss_im/api/partner.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/partner.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class PartnerLogic extends GetxController {
  final user = Get.find<UserLogic>();
  var list = <PartnerCircleModel>[].obs;
  var circleType = ''.obs;
  int page = 1;
  int size = 10;
  var isLike = 0.obs;
  var likeNum = 0.obs;

  var loading = false.obs;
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
        'type': circleType.value,
      };
      final List<dynamic> response = await getPartnerCircleList(params);
      final List<PartnerCircleModel> newData =
          response.map((item) => PartnerCircleModel.fromJson(item)).toList();
      print(response);
      if (isRefresh) {
        list.value = newData;
      } else {
        list.addAll(newData);
      }
      print('list.length');
      print(list.length);

      print(page);
      page++;
      print(page);
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> like(id) async {
    try {
      await createLike({'uuid': id});
    } catch (e) {
      print('Error in like function: $e'); // 改进：更详细的错误信息
    }
  }

  Future<void> circle(platform, content, moment, images) async {
    try {
      await createCircle({
        'platform': platform,
        'content': content,
        'moment': moment,
        'images': images,
        'org_uuid': user.infoModel.value!.orgUuid,
      });
      await Get.toNamed(AppRoutes.createSuccessPage);
      refreshData();
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
