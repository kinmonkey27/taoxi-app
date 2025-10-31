import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

///获取用户信息
Future getUserInfo() async {
  final response = await api.get('v100/user/getUserInfo');
  return response!.data;
}

/// 修改用户信息
Future updateUserInfo(Map<String, dynamic> data) async {
  final res = await api.post('v100/user/setUserInfo', data: data);
  return res!.data;
}

///获取用户团队月度数据
Future getTeamData() async {
  final response = await api.get('v100/user/team');
  return response!.data;
}
