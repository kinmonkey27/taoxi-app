import 'package:boss_im/api/address.dart';
import 'package:boss_im/api/order.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/models/order.dart';
import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:get/get.dart';

class OrderLogic extends GetxController {
  final goods = Get.find<GoodsLogic>();

  final orderModel = Rx<OrderModel?>(null);
  late final List<BaseListLogic<OrderModel>> tabLogics;
  final statusList = <dynamic>[
    '未支付',
    '待发货',
    '已发货',
    '已确认收货',
    '申请退货',
    '退货完成',
    '已取消'
  ];
  final status = ''.obs;
  final tabList = [
    {'name': '全部', 'value': 'all'},
    {'name': '待发货', 'value': '1'},
    {'name': '待收货', 'value': '2'},
    {'name': '已完成', 'value': '3'},
  ];

  @override
  void onInit() {
    tabLogics = List.generate(statusList.length, (index) {
      return BaseListLogic<OrderModel>(
        fetchData: (page, size) => getList(index, page, size),
      );
    });
    tabLogics[0].onRefresh();
    super.onInit();
  }

  Future<List<OrderModel>> getList(int index, int page, int size) async {
    try {
      status.value = tabList[index]['value']!;
      final List<dynamic> res = await getOrderList({
        'status': status.value,
        'page': page,
        'size': size,
      });
      print(res);
      return res.map((e) => OrderModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> getDetail(id) async {
    try {
      final data = await getOrderDetail({'uuid': id});
      orderModel.value = OrderModel.fromJson(data);
      Get.toNamed(AppRoutes.orderDetailPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> confirm(id) async {
    try {
      await confirmOrder({'order_uuid': id});
      final currentIndex =
          tabList.indexWhere((e) => e['value'] == status.value);
      if (currentIndex != -1) {
        tabLogics[currentIndex].onRefresh();
      }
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
