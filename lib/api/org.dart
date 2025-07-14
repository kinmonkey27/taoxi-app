import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///创建订单
Future createOrgOrder(Map<String, dynamic> data) async {
  final response = await apiService.post('org/create/order/make', data: data);
  return response!.data;
}

///取消订单
Future cancelOrgOrder(Map<String, dynamic> data) async {
  final response = await apiService.post('org/order/cancel', data: data);
  return response!.data;
}

///获取numberId
Future<dynamic> getNumberId(Map<String, dynamic> data) async {
  final response = await apiService.get('friend/number_id', data: data);
  return response!.data;
}

///获取IMId
Future<dynamic> getIMId(Map<String, dynamic> data) async {
  final response = await apiService.get('friend/openim_uid', data: data);
  return response!.data;
}

///好友列表
Future getFriendList(Map<String, dynamic> data) async {
  final response = await apiService.get('friend/some', data: data);
  return response!.data;
}

///查询用户信息
Future searchUser(Map<String, dynamic> data) async {
  final response = await apiService.get('org/getUserInfo', data: data);
  return response!.data;
}
