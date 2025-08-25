import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///部落列表
Future getTribeData(Map<String, dynamic> data) async {
  final response = await apiService.get('tribe/list', data: data);
  return response!.data;
}

///发布费用
Future getTribePrice() async {
  final response = await apiService.get('tribe/getPrice');
  return response!.data;
}

///发布部落
Future createTribe(Map<String, dynamic> data) async {
  final response = await apiService.post('tribe/create', data: data);
  return response!.data;
}

///删除部落
Future delTribe(Map<String, dynamic> data) async {
  final response = await apiService.post('tribe/del', data: data);
  return response!.data;
}

///部落点赞
Future likeTribe(Map<String, dynamic> data) async {
  final response = await apiService.post('tribe/zan', data: data);
  return response!.data;
}

///评论列表
Future getReplyData(Map<String, dynamic> data) async {
  final response = await apiService.get('tribe/callList', data: data);
  return response!.data;
}

///发布评论
Future replyTribe(Map<String, dynamic> data) async {
  final response = await apiService.post('tribe/call', data: data);
  return response!.data;
}

///删除评论
Future delReply(Map<String, dynamic> data) async {
  final response = await apiService.post('tribe/delCall', data: data);
  return response!.data;
}
