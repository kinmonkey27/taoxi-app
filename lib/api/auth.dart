import '../utils/access_request.dart';

final AccessRequest api = AccessRequest();

/// 注册验证码
Future getRegisterCode(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/mobile/registerCode', data: data);
  return res!.data;
}

/// 注册
Future register(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/mobile/register', data: data);
  return res!.data;
}

/// 忘记密码验证码
Future getForgetCode(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/mobile/forgotPwdCode', data: data);
  return res!.data;
}

/// 忘记密码
Future resetPassword(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/mobile/forgotPassword', data: data);
  return res!.data;
}

/// 登录
Future login(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/mobile/login', data: data);
  return res!.data;
}

/// 登出
Future logout() async {
  final res = await api.post('v100/auth/logout');
  return res!.data;
}

/// 注销验证码
Future getDeleteCode(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/sms/userCancelCode', data: data);
  return res!.data;
}

/// 注销
Future deleteAccount(Map<String, dynamic> data) async {
  final res = await api.post('v100/auth/cancel', data: data);
  return res!.data;
}
