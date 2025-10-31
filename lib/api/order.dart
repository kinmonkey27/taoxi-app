import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

/// 创建订单
Future createOrder(Map<String, dynamic> data) async {
  final res = await api.post('v100/order/create', data: data);
  return res!.data;
}

/// 确认收货
Future confirmOrder(Map<String, dynamic> data) async {
  final res = await api.post('v100/order/confirm', data: data);
  return res!.data;
}

/// 订单列表
Future getOrderList(Map<String, dynamic> data) async {
  final res = await api.get('v100/order/list', data: data);
  return res!.data;
}

/// 订单详情
Future getOrderDetail(Map<String, dynamic> data) async {
  final res = await api.get('v100/order/detail', data: data);
  return res!.data;
}
