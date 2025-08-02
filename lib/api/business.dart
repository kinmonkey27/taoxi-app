import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///商家列表
Future getBusinessList(Map<String, dynamic> data) async {
  final response = await apiService.get('shop/list', data: data);
  return response!.data;
}

///商家详情
Future getBusinessDetail(Map<String, dynamic> data) async {
  final response = await apiService.get('shop/detail', data: data);
  return response!.data;
}

///商家申请
Future businessApply(Map<String, dynamic> data) async {
  final response = await apiService.post('shop/apply', data: data);
  return response!.data;
}

///我的申请列表
Future getApplyList() async {
  final response = await apiService.get('shop/myApply');
  return response!.data;
}

///确认订单
Future createOrder(Map<String, dynamic> data) async {
  final response = await apiService.post('shop/orderDone', data: data);
  return response!.data;
}

///消费金
Future getConsume() async {
  final response = await apiService.get('shop/shopRate');
  return response!.data;
}

///申请商家信息
Future getPledgeInfo() async {
  final response = await apiService.get('shop/getPledge');
  return response!.data;
}

///支付
Future payShop(Map<String, dynamic> data) async {
  final response = await apiService.post('shop/createOrder', data: data);
  return response!.data;
}
