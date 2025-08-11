import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///兑换BTT手续费
Future getTradeRate() async {
  final response = await apiService.get('btt/transfer/rate');
  return response!.data;
}

///BTT转账
Future tradeBtt(Map<String, dynamic> data) async {
  final response = await apiService.post('btt/transfer/create', data: data);
  return response!.data;
}

///消费金兑换BTT数量
Future getBttRate(Map<String, dynamic> data) async {
  final response = await apiService.get('btt/toBttRate', data: data);
  return response!.data;
}

///消费金兑换BTT
Future getChangeBTT(Map<String, dynamic> data) async {
  final response = await apiService.post('btt/toBtt', data: data);
  return response!.data;
}

///BTB兑换消费金
Future getChangeBTB(Map<String, dynamic> data) async {
  final response = await apiService.post('btt/changeBtt', data: data);
  return response!.data;
}

///BTT交易记录
Future getBTTRecordList(Map<String, dynamic> data) async {
  final response = await apiService.get('btt/change', data: data);
  return response!.data;
}

///消费金交易记录
Future getConsumeRecordList(Map<String, dynamic> data) async {
  final response = await apiService.get('shop/balance/change', data: data);
  return response!.data;
}

///算力包列表
Future getBTPriceInfo(Map<String, dynamic> data) async {
  final response = await apiService.get('value/state/list', data: data);
  return response!.data;
}

///算力包列表
Future getProductsList(Map<String, dynamic> data) async {
  final response = await apiService.get('value/add/some', data: data);
  return response!.data;
}

///授权算力包列表
Future getProductsAuthList(Map<String, dynamic> data) async {
  final response = await apiService.get('value/add/my', data: data);
  return response!.data;
}

///算力包详情
Future getProductsInfo(Map<String, dynamic> data) async {
  final response = await apiService.get('value/add/detail', data: data);
  return response!.data;
}

///购买算力包
Future createProducts(Map<String, dynamic> data) async {
  final response = await apiService.post('value/add/do', data: data);
  return response!.data;
}

///授权算力包详情
Future getProductsAuthInfo(Map<String, dynamic> data) async {
  final response = await apiService.get('value/add/order/detail', data: data);
  return response!.data;
}

///授权算力包赠送记录
Future getGiveList(Map<String, dynamic> data) async {
  final response = await apiService.get('value/add/order/some', data: data);
  return response!.data;
}

///BT签到详情
Future getBTSignInfo() async {
  final response = await apiService.get('value/sign/detail');
  return response!.data;
}

///BT积分签到
Future updateSign() async {
  final response = await apiService.post('value/sign/do');
  return response!.data;
}

///BT积分交易详情
Future getBTDetail() async {
  final response = await apiService.get('value/org/detail');
  return response!.data;
}

///BT交易记录
Future getBTRecordList(Map<String, dynamic> data) async {
  final response = await apiService.get('value/org/change/some', data: data);
  return response!.data;
}

///BT可购买列表
Future getBuyBTList() async {
  final response = await apiService.get('value/rate/detail');
  return response!.data;
}

///购买BT
Future createBuyBT(Map<String, dynamic> data) async {
  final response = await apiService.post('value/order/create', data: data);
  return response!.data;
}

///BT转换rmb
Future getRMBRate(Map<String, dynamic> data) async {
  final response = await apiService.get('value/currency/change', data: data);
  return response!.data;
}

///BT转账手续费
Future getTransferPremium() async {
  final response = await apiService.get('value/transfer/rate/detail');
  return response!.data;
}

///BT提现手续费
Future getPayoutsPremium() async {
  final response = await apiService.get('value/withdraw/rate/detail');
  return response!.data;
}

///BT转账
Future updateTransfer(Map<String, dynamic> data) async {
  final response = await apiService.post('value/transfer/create', data: data);
  return response!.data;
}

///BT提现
Future updatePayouts(Map<String, dynamic> data) async {
  final response = await apiService.post('value/withdraw/create', data: data);
  return response!.data;
}

///BT任务
Future getTaskList() async {
  final response = await apiService.get('value/task/some');
  return response!.data;
}
