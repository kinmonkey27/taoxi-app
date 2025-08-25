class TribeModel {
  int uuid;
  int orgUuid;
  String desc;
  List<String> images;
  String status;
  int isTop;
  int zanNum;
  int callNum;
  int isZan;
  int isDel;
  String updatedAt;
  String nickname;
  String createdAt;
  String avatar;

  TribeModel({
    required this.uuid,
    required this.orgUuid,
    required this.desc,
    required this.images,
    required this.status,
    required this.isTop,
    required this.zanNum,
    required this.callNum,
    required this.isZan,
    required this.isDel,
    required this.createdAt,
    required this.nickname,
    required this.avatar,
    required this.updatedAt,
  });

  factory TribeModel.fromJson(Map<String, dynamic> json) {
    return TribeModel(
      uuid: json['uuid'] as int,
      orgUuid: json['org_uuid'] as int,
      desc: json['desc'] as String,
      images: (json['images'] as List).cast<String>(), // 列表类型转换
      status: json['status'] as String,
      isTop: json['is_top'] as int,
      zanNum: json['zan_num'] as int,
      callNum: json['call_num'] as int,
      isZan: json['isZan'] as int,
      isDel: json['isDel'] as int,
      createdAt: json['created_at'] as String,
      nickname: json['nickname'] as String,
      avatar: json['avatar'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }
}

class CommentModel {
  int uuid;
  int orgUuid;
  int tribeUuid;
  String desc;
  String status;
  int isDel;
  String updatedAt;
  String nickname;
  String createdAt;
  String avatar;

  CommentModel({
    required this.uuid,
    required this.orgUuid,
    required this.tribeUuid,
    required this.desc,
    required this.status,
    required this.isDel,
    required this.createdAt,
    required this.nickname,
    required this.avatar,
    required this.updatedAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      uuid: json['uuid'] as int,
      orgUuid: json['org_uuid'] as int,
      tribeUuid: json['tribe_uuid'] as int,
      desc: json['desc'] as String,
      status: json['status'] as String,
      isDel: json['isDel'] as int,
      createdAt: json['created_at'] as String,
      nickname: json['nickname'] as String,
      avatar: json['avatar'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }
}
