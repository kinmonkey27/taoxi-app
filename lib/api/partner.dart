import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///公告列表
Future getNoticeList(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/notice/list', data: data);
  return response!.data;
}

///公告详情
Future getNoticeDetail(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/notice/detail', data: data);
  return response!.data;
}

///课堂列表
Future getLecturesList(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/video/list', data: data);
  return response!.data;
}

///课堂详情
Future getLecturesDetail(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/video/detail', data: data);
  return response!.data;
}

///资料列表
Future getMaterialList(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/resource/list', data: data);
  return response!.data;
}

///伙伴圈列表
Future getPartnerCircleList(Map<String, dynamic> data) async {
  final response = await apiService.get('partner/moment/list', data: data);
  return response!.data;
}

///伙伴圈发布
Future createCircle(Map<String, dynamic> data) async {
  final response = await apiService.post('partner/moment/do', data: data);
  return response!.data;
}

///伙伴圈点赞
Future createLike(Map<String, dynamic> data) async {
  final response = await apiService.post('partner/moment/like', data: data);
  return response!.data;
}
