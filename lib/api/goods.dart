import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

/// 获取分类列表
Future getClassList() async {
  final res = await api.get('v100/goodClass/list');
  return res!.data;
}

/// 商品列表
Future getGoodsList(Map<String, dynamic> data) async {
  final res = await api.get('v100/good/list', data: data);
  return res!.data;
}

/// 商品详情
Future getGoodsDetail(Map<String, dynamic> data) async {
  final res = await api.get('v100/good/detail', data: data);
  return res!.data;
}
