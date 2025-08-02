class AliveModel {
  final dynamic title;
  final dynamic addNum;
  final dynamic createdAt;

  AliveModel({
    required this.title,
    required this.addNum,
    required this.createdAt,
  });

  factory AliveModel.fromJson(Map<String, dynamic> json) {
    return AliveModel(
      title: json['title'],
      addNum: json['add_num'],
      createdAt: json['created_at'],
    );
  }
}

class AliveInfoModel {
  final dynamic aliveNum;
  final dynamic addNum;
  final dynamic rate;

  AliveInfoModel({
    required this.aliveNum,
    required this.addNum,
    required this.rate,
  });

  factory AliveInfoModel.fromJson(Map<String, dynamic> json) {
    return AliveInfoModel(
      aliveNum: json['alive_num'].toString(),
      addNum: json['add_num'].toString(),
      rate: json['rate'].toString(),
    );
  }
}

class AliveBalanceModel {
  final dynamic balance;
  final dynamic aliveNum;
  final dynamic shopNum;
  final dynamic bttNum;

  AliveBalanceModel({
    required this.balance,
    required this.aliveNum,
    required this.shopNum,
    required this.bttNum,
  });

  factory AliveBalanceModel.fromJson(Map<String, dynamic> json) {
    return AliveBalanceModel(
      balance: json['balance'],
      aliveNum: json['alive_num'],
      shopNum: json['shop_num'],
      bttNum: json['btt_num'],
    );
  }
}
