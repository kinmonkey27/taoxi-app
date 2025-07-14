import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///协议列表
Future getProtocolList() async {
  final response = await apiService.get('helper/helperArticles/some');
  return response!.data;
}

///协议详情
Future<Map<String, dynamic>> getProtocolDetail(String code) async {
  final response = await apiService.get('helper/helperArticles/detail/$code');
  return response?.data;
}

///版本列表
Future getVersionList() async {
  final response = await apiService.get('helper/helperVersions/some');
  return response!.data;
}

///版本详情
Future<Map<String, dynamic>> getVersionDetail(String version) async {
  final response =
      await apiService.get('helper/helperVersions/detail/$version');
  return response!.data;
}

///最新版本
Future getNewVersion() async {
  final response = await apiService.get('helper/helperVersions/lastVersion');
  return response!.data;
}
