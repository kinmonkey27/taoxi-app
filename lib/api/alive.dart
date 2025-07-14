import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///收益列表
Future getAliveList(Map<String, dynamic> data) async {
  final response = await apiService.get('alive/addList', data: data);
  return response!.data;
}

///积分宝详情
Future getAliveInfo() async {
  final response = await apiService.get('alive/info');
  return response!.data;
}

///存入
Future getDeposit(Map<String, dynamic> data) async {
  final response = await apiService.post('alive/doIn', data: data);
  return response!.data;
}

///取出
Future getRemove(Map<String, dynamic> data) async {
  final response = await apiService.post('alive/doOut', data: data);
  return response!.data;
}

///所选等级信息
Future getAliveBalance() async {
  final response = await apiService.get('alive/myValue');
  return response!.data;
}
