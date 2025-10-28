import 'package:get/get.dart';

/// 简化多语言 hint 调用，例如 hint('mobile') => 请输入手机号
String hint(String key) {
  return 'hint'.trArgs([key.tr]);
}

String error(String key) {
  return 'error'.trArgs([key.tr]);
}
