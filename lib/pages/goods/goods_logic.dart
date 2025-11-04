import 'package:boss_im/api/goods.dart';
import 'package:boss_im/models/goods.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class GoodsLogic extends GetxController {
  final classList = <dynamic>[].obs;
  final classUuid = 0.obs;
  final searchKey = ''.obs;
  final goodsModel = Rx<GoodsModel?>(null);
  late final BaseListLogic<GoodsModel> baseLogic;

  @override
  void onInit() {
    super.onInit();
    getClass();
    baseLogic = BaseListLogic<GoodsModel>(fetchData: getList);
    baseLogic.onRefresh();
  }

  Future<void> getClass() async {
    try {
      final List<dynamic> data = await getClassList();
      final allCategory = {'uuid': 0, 'class_title': '全部'};
      data.insert(0, allCategory);
      classList.assignAll(data);
    } catch (e) {
      print(e);
    }
  }

  Future<List<GoodsModel>> getList(int page, int size) async {
    try {
      final List<dynamic> res = await getGoodsList({
        'class_uuid': classUuid.value,
        'key': searchKey.value,
        'page': page,
        'size': size,
      });
      return res.map((e) => GoodsModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }

  Future<void> getDetail(id) async {
    try {
      final data = await getGoodsDetail({'uuid': id});
      goodsModel.value = GoodsModel.fromJson(data);
      Get.toNamed(AppRoutes.goodsDetailPage);
    } catch (e) {
      print(e);
    }
  }

  void goBuy() {
    Get.toNamed(AppRoutes.orderCreatePage);
  }
}
