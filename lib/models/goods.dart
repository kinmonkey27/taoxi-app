class GoodsModel {
  final dynamic uuid;
  final int? classUuid;
  final dynamic goodName;
  final dynamic goodThumb;
  final List<String> goodImgs;
  final num? goodPrice;
  final num? linePrice;
  final num? givePoint;
  final dynamic status;
  final dynamic sellNum;
  final dynamic haveNum;
  final List<String> content;
  final dynamic createdAt;
  final dynamic updatedAt;

  GoodsModel({
    required this.uuid,
    this.classUuid,
    required this.goodName,
    required this.goodThumb,
    required this.goodImgs,
    required this.goodPrice,
    this.linePrice,
    this.givePoint,
    required this.status,
    required this.sellNum,
    required this.haveNum,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GoodsModel.fromJson(Map<String, dynamic> json) {
    return GoodsModel(
      uuid: json['uuid'],
      classUuid: json['class_uuid'],
      goodName: json['good_name'],
      goodThumb: json['good_thumb'],
      goodImgs: List<String>.from(json['good_imgs']),
      goodPrice: json['good_price'],
      linePrice: json['line_price'],
      givePoint: json['give_point'],
      status: json['status'],
      sellNum: json['sell_num'],
      haveNum: json['have_num'],
      content: List<String>.from(json['content']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class BannerModel {
  final dynamic image;
  final dynamic link;

  BannerModel({
    required this.image,
    required this.link,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      image: json['image'],
      link: json['link'],
    );
  }
}
