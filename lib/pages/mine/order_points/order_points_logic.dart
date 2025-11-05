import 'package:boss_im/api/address.dart';
import 'package:boss_im/api/goods.dart';
import 'package:boss_im/api/points.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/models/order.dart';
import 'package:boss_im/pages/mine/goods_points/goods_points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class OrderPointsLogic extends GetxController {
  final goods = Get.find<GoodsPointsLogic>();
  final list = <AddressModel>[].obs;
  final desc = ''.obs;
  final addressModel = Rx<AddressModel?>(null);
  final orderModel = Rx<OrderModel?>(null);
  late final BaseListLogic<OrderModel> baseLogic;
  final statusList = <dynamic>[
    '未支付',
    '待发货',
    '已发货',
    '已确认收货',
    '申请退货',
    '退货完成',
    '已取消'
  ];
  @override
  void onInit() {
    super.onInit();
    getAddress();
    baseLogic = BaseListLogic<OrderModel>(fetchData: getList);
    baseLogic.onRefresh();
  }

  Future<List<OrderModel>> getList(int page, int size) async {
    try {
      final List<dynamic> res = await getPointsOrderList(
          {'status': 'all', 'page': page, 'size': size});
      print(res);
      return res.map((e) => OrderModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }

  Future<void> getDetail(id) async {
    try {
      final data = await getPointsOrderDetail({'uuid': id});
      print(data);
      orderModel.value = OrderModel.fromJson(data);
      Get.toNamed(AppRoutes.orderPointsDetailPage);
    } catch (e) {
      print(e);
    }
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
        'good_uuid': goods.goodsModel.value!.uuid,
        'address_uuid': addressModel.value!.uuid,
        'desc': desc.value,
      });
      Get.toNamed(AppRoutes.orderPointsResultPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> confirm(id) async {
    try {
      await confirmPointsOrder({'order_uuid': id});
      baseLogic.onRefresh();
    } catch (e) {
      print(e);
    }
  }

  @override
  void onClose() {
    goods.baseLogic.onRefresh();
    super.onClose();
  }
}
