import 'org.dart';

class PostModel {
  final int uuid;
  final int forumThreadUuid;
  final int orgUuid;
  final int userUuid;
  final int parentPostUuid;
  final String worldLanguageUuid;
  final String title;
  final String description;
  final String content;
  int approveNum;
  final int isReply;
  final int status;
  final String createdAt;
  final String updatedAt;
  int approveStatus;
  final int followStatus;
  final OrgModel org;
  final List<MediaModel> medias;
  PostModel({
    required this.uuid,
    required this.forumThreadUuid,
    required this.orgUuid,
    required this.userUuid,
    required this.parentPostUuid,
    required this.worldLanguageUuid,
    required this.title,
    required this.description,
    required this.content,
    required this.approveNum,
    required this.isReply,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.approveStatus,
    required this.followStatus,
    required this.org,
    required this.medias,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      uuid: json['uuid'],
      forumThreadUuid: json['forum_thread_uuid'],
      orgUuid: json['org_uuid'],
      userUuid: json['user_uuid'],
      parentPostUuid: json['parent_post_uuid'],
      worldLanguageUuid: json['world_language_uuid'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      approveNum: json['approve_num'] ?? 0,
      isReply: json['is_reply'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      approveStatus: json['approve_status'] ?? 0,
      followStatus: json['follow_status'],
      org: OrgModel.fromJson(json['org']),
      medias: (json['medias'] as List)
          .map((media) => MediaModel.fromJson(media))
          .toList(),
    );
  }
}

class MediaModel {
  final int uuid;
  final int forumPostUuid;
  final String mimeType;
  final String url;
  final int size;
  final DateTime createdAt;
  final DateTime updatedAt;

  MediaModel({
    required this.uuid,
    required this.forumPostUuid,
    required this.mimeType,
    required this.url,
    required this.size,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) {
    return MediaModel(
      uuid: json['uuid'],
      forumPostUuid: json['forum_post_uuid'],
      mimeType: json['mime_type'],
      url: json['url'],
      size: json['size'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
