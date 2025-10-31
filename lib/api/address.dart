import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

/// 获取地址列表
Future getAddressList() async {
  final res = await api.get('v100/user/getUserAddressList');
  return res!.data;
}

/// 地址详情
Future getAddressInfo(Map<String, dynamic> data) async {
  final res = await api.get('v100/user/getUserAddressInfo', data: data);
  return res!.data;
}

/// 修改地址
Future updateAddress(Map<String, dynamic> data) async {
  final res = await api.post('v100/user/setUserAddress', data: data);
  return res!.data;
}

/// 删除地址
Future deleteAddress(Map<String, dynamic> data) async {
  final res = await api.post('v100/user/delUserAddress', data: data);
  return res!.data;
}
