import 'dart:io';

import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///语言列表
Future getLanguageList() async {
  final response = await apiService.get('common/language/all');
  return response!.data;
}

///上传图片
Future updateImg(File imageFile) async {
  final response = await apiService.uploadImage('common/file/image', imageFile);
  return response!.data;
}
