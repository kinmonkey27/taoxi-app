import 'org.dart';

class PartnerModel {
  final dynamic uuid;
  final String title;
  final String desc;
  final String? content;
  final String? thumb;
  final String? video;
  final int? viewNum;
  final String createdAt;
  final String updatedAt;
  final int? isRead;

  PartnerModel({
    required this.uuid,
    required this.title,
    required this.desc,
    this.content,
    this.thumb,
    this.video,
    this.viewNum,
    required this.createdAt,
    required this.updatedAt,
    this.isRead,
  });

  factory PartnerModel.fromJson(Map<String, dynamic> json) {
    return PartnerModel(
      uuid: json['uuid'],
      title: json['title'],
      desc: json['desc'],
      content: json['content'],
      thumb: json['thumb'],
      video: json['video'],
      viewNum: json['view_num'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      isRead: json['is_read'],
    );
  }
}

class PartnerMaterialModel {
  final dynamic uuid;
  final dynamic title;
  final dynamic content;
  final List<String> video;
  final dynamic pdf;
  final dynamic createdAt;
  final dynamic updatedAt;

  PartnerMaterialModel({
    required this.uuid,
    required this.title,
    required this.content,
    required this.video,
    required this.pdf,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PartnerMaterialModel.fromJson(Map<String, dynamic> json) {
    return PartnerMaterialModel(
      uuid: json['uuid'],
      title: json['title'],
      content: json['content'],
      video: List<String>.from(json['video']),
      pdf: json['pdf'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class PartnerCircleModel {
  final dynamic uuid;
  final dynamic orgUuid;
  final dynamic platform;
  final dynamic content;
  final dynamic moment;
  final List<String> images;
  final dynamic status;
  final dynamic giveBt;
  dynamic likeNum;
  final dynamic mark;
  final dynamic createdAt;
  final dynamic updatedAt;
  final OrgModel orgInfo;
  dynamic isLike;

  PartnerCircleModel({
    required this.uuid,
    required this.orgUuid,
    required this.platform,
    required this.content,
    required this.moment,
    required this.images,
    required this.status,
    required this.giveBt,
    required this.likeNum,
    required this.mark,
    required this.createdAt,
    required this.updatedAt,
    required this.orgInfo,
    required this.isLike,
  });

  factory PartnerCircleModel.fromJson(Map<String, dynamic> json) {
    return PartnerCircleModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      platform: json['platform'],
      content: json['content'],
      moment: json['moment'],
      images: List<String>.from(json['images']),
      status: json['status'],
      giveBt: json['give_bt'],
      likeNum: json['like_num'],
      mark: json['mark'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      orgInfo: OrgModel.fromJson(json['orgInfo'] as Map<String, dynamic>),
      isLike: json['is_like'],
    );
  }
}
