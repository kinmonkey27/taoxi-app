import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///语言列表
Future getLanguageList() async {
  final response = await apiService.get('common/language/all');
  return response!.data;
}
