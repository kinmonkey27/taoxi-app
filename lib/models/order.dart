class OrderModel {
  final dynamic uuid;
  final dynamic userUuid;
  final dynamic goodUuid;
  final dynamic orderSn;
  final dynamic num;
  final dynamic price;
  final dynamic total;
  final dynamic pointNum;
  final dynamic name;
  final dynamic mobile;
  final dynamic address;
  final dynamic payType;
  final dynamic remotePayId;
  final dynamic expressUuid;
  final dynamic expressSn;
  final dynamic status;
  final dynamic desc;
  final dynamic createdAt;
  final dynamic updatedAt;
  final String? time;
  final String? expressTitle;
  final Goods good;

  OrderModel({
    required this.uuid,
    required this.userUuid,
    required this.goodUuid,
    required this.orderSn,
    this.num,
    required this.price,
    required this.total,
    required this.pointNum,
    required this.name,
    required this.mobile,
    required this.address,
    required this.payType,
    required this.remotePayId,
    required this.expressUuid,
    required this.expressSn,
    required this.status,
    required this.desc,
    required this.createdAt,
    required this.updatedAt,
    this.time,
    this.expressTitle,
    required this.good,
  });

  factory OrderModel.fromJson(Map<dynamic, dynamic> json) {
    return OrderModel(
      uuid: json['uuid'],
      userUuid: json['user_uuid'],
      goodUuid: json['good_uuid'],
      orderSn: json['order_sn'],
      num: json['num'],
      price: json['price'],
      total: json['total'],
      pointNum: json['point_num'] ?? 0,
      name: json['name'],
      mobile: json['mobile'],
      address: json['address'],
      payType: json['pay_type'],
      remotePayId: json['remote_pay_id'],
      expressUuid: json['express_uuid'],
      expressSn: json['express_sn'],
      status: json['status'],
      desc: json['desc'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      time: json['createdAt'],
      expressTitle: json['expressTitle'],
      good: Goods.fromJson(json['good']),
    );
  }
}

class Goods {
  final String goodName;
  final String goodThumb;

  Goods({
    required this.goodName,
    required this.goodThumb,
  });

  // 手动 fromJson
  factory Goods.fromJson(Map<String, dynamic> json) {
    return Goods(
      goodName: json['good_name'],
      goodThumb: json['good_thumb'],
    );
  }
}
