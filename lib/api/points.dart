import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

/// 创建订单
Future createPointsOrder(Map<String, dynamic> data) async {
  final res = await api.post('v100/pointOrder/create', data: data);
  return res!.data;
}

/// 确认收货
Future confirmPointsOrder(Map<String, dynamic> data) async {
  final res = await api.post('v100/pointOrder/confirm', data: data);
  return res!.data;
}

/// 订单列表
Future getPointsOrderList(Map<String, dynamic> data) async {
  final res = await api.get('v100/pointOrder/list', data: data);
  return res!.data;
}

/// 订单详情
Future getPointsOrderDetail(Map<String, dynamic> data) async {
  final res = await api.get('v100/pointOrder/detail', data: data);
  return res!.data;
}
