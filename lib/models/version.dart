class VersionModel {
  final dynamic uuid;
  final String version;
  final String url;
  final String platform;
  final String title;
  final String content;
  final String createdAt;
  final String updatedAt;
  final num isForce;

  VersionModel({
    required this.uuid,
    required this.version,
    required this.url,
    required this.platform,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.isForce,
  });

  factory VersionModel.fromJson(Map<String, dynamic> json) {
    return VersionModel(
      uuid: json['uuid'],
      version: json['version'],
      url: json['url'],
      platform: json['platform'],
      title: json['title'],
      content: json['content'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      isForce: json['is_force'],
    );
  }
}
