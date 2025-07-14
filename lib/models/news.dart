import 'org.dart';

class NewsModel {
  final int uuid;
  final int platformUuid;
  final int orgUuid;
  final int creatorUuid;
  final String languageUuid;
  final String title;
  final String thumbUrl;
  final String description;
  final String content;
  final String status;
  final String fromType;
  final String from;
  final String sendOut;
  final int approveNum;
  final String createdAt;
  final String updatedAt;
  final int approveStatus;
  final int followStatus;
  final OrgModel? org;
  NewsModel({
    required this.uuid,
    required this.platformUuid,
    required this.orgUuid,
    required this.creatorUuid,
    required this.languageUuid,
    required this.title,
    required this.thumbUrl,
    required this.description,
    required this.content,
    required this.status,
    required this.fromType,
    required this.from,
    required this.sendOut,
    required this.approveNum,
    required this.createdAt,
    required this.updatedAt,
    required this.approveStatus,
    required this.followStatus,
    this.org,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      uuid: json['uuid'],
      platformUuid: json['platform_uuid'],
      orgUuid: json['org_uuid'],
      creatorUuid: json['creator_uuid'],
      languageUuid: json['language_uuid'],
      title: json['title'],
      thumbUrl: json['thumb_url'],
      description: json['description'],
      content: json['content'],
      status: json['status'],
      fromType: json['from_type'],
      from: json['from'],
      sendOut: json['send_out'],
      approveNum: json['approve_num'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      approveStatus: json['approve_status'],
      followStatus: json['follow_status'],
      org: json['org'] != null ? OrgModel.fromJson(json['org']) : null,
    );
  }
}
