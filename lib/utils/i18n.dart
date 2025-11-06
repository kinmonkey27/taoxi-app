import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// 简化多语言 hint 调用，例如 hint('mobile') => 请输入手机号
hint(String key) {
  return 'hint'.trArgs([key.tr]);
}

select(String key) {
  return 'select'.trArgs([key.tr]);
}

error(String key) {
  return 'error'.trArgs([key.tr]);
}

numberFormat(num value) {
  return NumberFormat('#,##0.##').format(value * 100);
}
