class BusinessModel {
  final dynamic uuid;
  final dynamic orgUuid;
  final dynamic name;
  final dynamic mobile;
  final dynamic title;
  final dynamic address;
  final dynamic intro;
  final dynamic thumb;
  final List<dynamic> images;
  final dynamic status;
  final dynamic pledge;
  final dynamic lng;
  final dynamic lat;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic distance;

  BusinessModel({
    this.uuid,
    this.orgUuid,
    this.name,
    this.mobile,
    this.title,
    this.address,
    this.intro,
    this.thumb,
    required this.images,
    this.status,
    this.pledge,
    this.lng,
    this.lat,
    this.createdAt,
    this.updatedAt,
    this.distance,
  });

  /// 从 JSON Map 创建 BusinessModel 对象
  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      name: json['name'],
      mobile: json['mobile'],
      title: json['title'],
      address: json['address'],
      intro: json['intro'],
      thumb: json['thumb'],
      images: List<dynamic>.from(json['images']),
      status: json['status'],
      pledge: json['pledge'],
      lng: json['lng'].toDouble(),
      lat: json['lat'].toDouble(),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      distance: json['distance'],
    );
  }
}

class SettlementModel {
  final dynamic image;
  final dynamic pledge;
  final dynamic discountPledge;

  SettlementModel({
    this.image,
    this.pledge,
    this.discountPledge,
  });

  /// 从 JSON Map 创建 BusinessModel 对象
  factory SettlementModel.fromJson(Map<String, dynamic> json) {
    return SettlementModel(
      image: json['image'],
      pledge: json['pledge'],
      discountPledge: json['discount_pledge'],
    );
  }
}
