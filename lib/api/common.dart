import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

///语言列表
Future getLanguageList() async {
  final response = await api.get('common/language/all');
  return response!.data;
}

///协议详情

Future getProtocolDetail(Map<String, dynamic> data) async {
  final res = await api.get('v100/page/detail', data: data);
  return res!.data;
}

///版本详情
Future getInit(String version) async {
  final response = await api.get('v100/util/detail');
  return response!.data;
}
