import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///帖子列表
Future getPostList(Map<String, dynamic> data) async {
  final response = await apiService.get('post/some', data: data);
  return response!.data;
}

///帖子详情
Future getPostDetail(Map<String, dynamic> data) async {
  final response = await apiService.get('post/detail', data: data);
  return response!.data;
}

///帖子点赞
Future updatePostTsan(Map<String, dynamic> data) async {
  final response = await apiService.post('post/approve', data: data);
  return response!.data;
}
