import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///提交反馈
Future uploadFeedback(Map<String, dynamic> data) async {
  final response = await apiService.post('v100/question/do', data: data);
  return response!.data;
}
