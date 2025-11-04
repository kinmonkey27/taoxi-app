import 'package:boss_im/api/goods.dart';
import 'package:boss_im/models/goods.dart';
import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SearchLogic extends GetxController {
  final logic = Get.find<GoodsLogic>();
  final searchKey = TextEditingController().obs;
  final goodsModel = Rx<GoodsModel?>(null);
  late final BaseListLogic<GoodsModel> baseLogic;

  @override
  void onInit() {
    super.onInit();
    baseLogic = BaseListLogic<GoodsModel>(fetchData: getList);
  }

  Future<List<GoodsModel>> getList(int page, int size) async {
    try {
      final List<dynamic> res = await getGoodsList({
        'class_uuid': 0,
        'key': searchKey.value.text,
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
      print(data);
      goodsModel.value = GoodsModel.fromJson(data);
      Get.toNamed(AppRoutes.goodsDetailPage);
    } catch (e) {
      print(e);
    }
  }

  @override
  void onClose() {
    searchKey.value.dispose();
    logic.baseLogic.onRefresh();
    super.onClose();
  }
}
