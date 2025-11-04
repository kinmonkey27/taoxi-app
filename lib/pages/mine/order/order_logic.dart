import 'package:boss_im/api/address.dart';
import 'package:boss_im/api/order.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class OrderLogic extends GetxController {
  final goods = Get.find<GoodsLogic>();
  final list = <AddressModel>[].obs;
  final payType = '1'.obs;
  final desc = ''.obs;
  final addressModel = Rx<AddressModel?>(null);

  /// 支付方式列表
  final payList = [
    {'icon': 'pay_ali', 'name': '支付宝支付', 'value': '1'},
    {'icon': 'pay_wechat', 'name': '微信支付', 'value': '2'},
  ].obs;
  @override
  void onInit() {
    getAddress();
    super.onInit();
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
      final param = {
        'good_uuid': goods.goodsModel.value!.uuid,
        'address_uuid': addressModel.value!.uuid,
        'pay_type': payType.value,
        'desc': desc.value,
      };
      await createOrder(param);
      goods.classUuid.value = goods.goodsModel.value!.classUuid;
      await goods.baseLogic.onRefresh();
      Get.toNamed(AppRoutes.orderResultPage);
    } catch (e) {
      print(e);
    }
  }

  @override
  void onClose() {
    goods.classUuid.value = 0;
    goods.baseLogic.onRefresh();
    super.onClose();
  }
}
