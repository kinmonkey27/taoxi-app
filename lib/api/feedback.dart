import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///提交反馈
Future uploadFeedback(Map<String, dynamic> data) async {
  final response = await apiService.post('custom/question/do', data: data);
  return response!.data;
}

Future getServe() async {
  final response = await apiService.get('custom/customer/info');
  return response!.data;
}
