import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///新闻列表
Future getNewsList(Map<String, dynamic> data) async {
  final response = await apiService.get('news/some', data: data);
  return response!.data;
}

///新闻详情
Future getNewsDetail(Map<String, dynamic> data) async {
  final response = await apiService.get('news/detail', data: data);
  return response!.data;
}

///新闻点赞
Future updateNewsTsan(Map<String, dynamic> data) async {
  final response = await apiService.post('news/approve', data: data);
  return response!.data;
}
