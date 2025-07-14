import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///邀请人列表
Future getInviteList(Map<String, dynamic> data) async {
  final response = await apiService.get('commission/some', data: data);
  return response!.data;
}

///贡献值明细列表
Future getContributeList(Map<String, dynamic> data) async {
  final response =
      await apiService.get('commission/contribution/some', data: data);
  return response!.data;
}

///等级列表信息
Future getGradeList(Map<String, dynamic> data) async {
  final response = await apiService.get('commission/grade/some', data: data);
  return response!.data;
}

///所选等级信息
Future getGradeInfo(Map<String, dynamic> data) async {
  final response =
      await apiService.get('commission/grade/progress', data: data);
  return response!.data;
}
