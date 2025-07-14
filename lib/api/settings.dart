import 'dart:io';
import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///获取用户信息
Future getUserInfo() async {
  final response = await apiService.post('setting/profile/userInfo');
  return response!.data;
}

///获取用户等级信息
Future getUserGrade() async {
  final response = await apiService.get('commission/grade/personal');
  return response!.data;
}

///修改语言
Future updateLanguage(Map<String, dynamic> data) async {
  final response =
      await apiService.post('setting/profile/selectLang', data: data);
  return response!.data;
}

///修改个人头像
Future updateAvatar(File imageFile) async {
  final response =
      await apiService.uploadImage('setting/profile/avatar', imageFile);
  return response!.data;
}

///修改个人昵称
Future updateNickname(Map<String, dynamic> data) async {
  final response =
      await apiService.post('setting/profile/nickname', data: data);
  return response!.data;
}
