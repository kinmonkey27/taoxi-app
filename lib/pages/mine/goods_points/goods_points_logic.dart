import 'package:boss_im/api/goods.dart';
import 'package:boss_im/models/goods.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class GoodsPointsLogic extends GetxController {
  final goodsModel = Rx<GoodsModel?>(null);
  late final BaseListLogic<GoodsModel> baseLogic;

  @override
  void onInit() {
    super.onInit();
    baseLogic = BaseListLogic<GoodsModel>(fetchData: getList);
    baseLogic.onRefresh();
  }

  Future<List<GoodsModel>> getList(int page, int size) async {
    try {
      final List<dynamic> res =
          await getPointsGoodsList({'page': page, 'size': size});
      return res.map((e) => GoodsModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }

  Future<void> getDetail(id) async {
    try {
      final data = await getPointsGoodsDetail({'uuid': id});
      goodsModel.value = GoodsModel.fromJson(data);
      Get.toNamed(AppRoutes.goodsPointDetailPage);
    } catch (e) {
      print(e);
    }
  }

  void goBuy() {
    Get.toNamed(AppRoutes.orderPointsCreatePage);
  }
}
