import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///收益列表
Future shopInfo(Map<String, dynamic> data) async {
  final response = await apiService.get('login/getToken', data: data);
  return response!.data;
}
