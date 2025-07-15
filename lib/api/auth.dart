import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///图片验证码
Future imgCode() async {
  final response = await apiService.get('auth/captcha');
  return response!.data;
}

///注册手机验证码
Future sendRegisterPhoneCode(Map<String, dynamic> data) async {
  final response =
      await apiService.post('auth/mobile/registerCode', data: data);
  return response!.data;
}

///手机号注册
Future registerPhone(Map<String, dynamic> data) async {
  final response = await apiService.post('auth/mobile/register', data: data);
  return response!.data;
}

///忘记密码手机号验证码
Future sendForgotPwdPhoneCode(Map<String, dynamic> data) async {
  final response =
      await apiService.post('auth/mobile/forgotPwdCode', data: data);
  return response!.data;
}

///手机号忘记密码
Future forgotPhonePassword(Map<String, dynamic> data) async {
  final response =
      await apiService.post('auth/mobile/forgotPassword', data: data);
  return response!.data;
}

///手机号登录
Future loginPhone(Map<String, dynamic> data) async {
  final response = await apiService.post('auth/mobile/login', data: data);
  return response!.data;
}

///实名认证详情
Future getAuthInfo() async {
  final response = await apiService.post('auth/userIdentityDetail');
  return response!.data;
}

///实名认证
Future realNameAuth(Map<String, dynamic> data) async {
  final response = await apiService.post('auth/userIdentityAuth', data: data);
  return response!.data;
}

///实名认证手机验证码
Future authCode(Map<String, dynamic> data) async {
  final response =
      await apiService.post('auth/sms/userIdentityAuthCode', data: data);
  return response!.data;
}

///安全密码手机验证码
Future getPayCode(Map<String, dynamic> data) async {
  final response =
      await apiService.post('setting/password/sendMobileCode', data: data);
  return response!.data;
}

///安全密码手机验证码
Future verifyPayCode(Map<String, dynamic> data) async {
  final response =
      await apiService.post('setting/password/checkCode', data: data);
  return response!.data;
}

///修改安全密码
Future updatePayPassword(Map<String, dynamic> data) async {
  final response =
      await apiService.post('setting/password/modifySecPassword', data: data);
  return response!.data;
}

///退出
Future exit() async {
  final response = await apiService.post('auth/logout');
  return response!.data;
}

///注销验证码
Future loginOutCode(Map<String, dynamic> data) async {
  final response = await apiService.post('auth/sms/userCancelCode', data: data);
  return response!.data;
}

///注销
Future loginOut(Map<String, dynamic> data) async {
  final response = await apiService.post('auth/cancel', data: data);
  return response!.data;
}
