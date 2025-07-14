class GameModel {
  final dynamic uuid;
  final String title;
  final String desc;
  final String code;
  final String icon;
  final String thumb;
  final String images;
  final dynamic countLimit;
  final dynamic totalCountLimit;
  final String fee;
  final dynamic status;
  final String createdAt;
  final String updatedAt;

  // 构造函数
  GameModel({
    required this.uuid,
    required this.title,
    required this.desc,
    required this.code,
    required this.icon,
    required this.thumb,
    required this.images,
    required this.countLimit,
    required this.totalCountLimit,
    required this.fee,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      uuid: json['uuid'],
      title: json['title'],
      desc: json['desc'],
      code: json['code'],
      icon: json['icon'],
      thumb: json['thumb'],
      images: json['images'],
      countLimit: json['count_limit'],
      totalCountLimit: json['total_count_limit'],
      fee: json['fee'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
