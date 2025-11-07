import 'package:boss_im/api/address.dart';
import 'package:boss_im/api/goods.dart';
import 'package:boss_im/api/order.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/models/goods.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class GoodsLogic extends GetxController {
  late final BaseListLogic<GoodsModel> baseLogic;

  final classList = <dynamic>[].obs;
  final classUuid = 0.obs;
  final searchKey = ''.obs;
  final goodsModel = Rx<GoodsModel?>(null);

  final addressList = <AddressModel>[].obs;
  final bannerList = <BannerModel>[].obs;
  final addressModel = Rx<AddressModel?>(null);
  final payType = '1'.obs;
  final desc = TextEditingController();

  /// 支付方式列表
  final payList = [
    {'icon': 'pay_ali', 'name': 'shop.pay.alipay'.tr, 'value': '1'},
    {'icon': 'pay_wechat', 'name': 'shop.pay.wechat'.tr, 'value': '2'},
  ].obs;
  @override
  void onInit() {
    super.onInit();
    getClass();
    baseLogic = BaseListLogic<GoodsModel>(fetchData: getList);
    baseLogic.onRefresh();
    getBanner();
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

  Future<void> getBanner() async {
    try {
      final List<dynamic> res = await getBannerList();
      bannerList.value = res.map((item) => BannerModel.fromJson(item)).toList();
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
      print(res);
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
    getAddress();
  }

  Future<void> getAddress() async {
    try {
      final List<dynamic> res = await getAddressList();
      addressList.value =
          res.map((item) => AddressModel.fromJson(item)).toList();
      addressModel.value =
          addressList.firstWhereOrNull((item) => item.isCommon == 1);
    } catch (e) {
      print(e);
    }
  }

  Future<void> create() async {
    try {
      final param = {
        'good_uuid': goodsModel.value!.uuid,
        'address_uuid': addressModel.value!.uuid,
        'pay_type': payType.value,
        'desc': desc.text,
      };
      await createOrder(param);
      classUuid.value = goodsModel.value!.classUuid!;
      await baseLogic.onRefresh();
      Get.toNamed(AppRoutes.orderResultPage);
    } catch (e) {
      print(e);
    }
  }
}
