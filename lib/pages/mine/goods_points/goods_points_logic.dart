import 'package:boss_im/api/address.dart';
import 'package:boss_im/api/goods.dart';
import 'package:boss_im/api/points.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/models/goods.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class GoodsPointsLogic extends GetxController {
  final goodsModel = Rx<GoodsModel?>(null);
  final list = <AddressModel>[].obs;
  final addressModel = Rx<AddressModel?>(null);
  late final BaseListLogic<GoodsModel> baseLogic;
  final desc = TextEditingController();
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
    getAddress();
    Get.toNamed(AppRoutes.orderPointsCreatePage);
  }

  Future<void> getAddress() async {
    try {
      final List<dynamic> res = await getAddressList();
      list.value = res.map((item) => AddressModel.fromJson(item)).toList();
      addressModel.value = list.firstWhereOrNull((item) => item.isCommon == 1);
    } catch (e) {
      print(e);
    }
  }

  Future<void> create() async {
    try {
      await createPointsOrder({
        'good_uuid': goodsModel.value!.uuid,
        'address_uuid': addressModel.value!.uuid,
        'desc': desc.text,
      });
      Get.toNamed(AppRoutes.orderPointsResultPage);
    } catch (e) {
      print(e);
    }
  }
}
