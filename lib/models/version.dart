class VersionModel {
  final String version;
  final String lowVersion;

  final String url;
  final String platform;
  final String content;
  final num isForce;

  VersionModel({
    required this.version,
    required this.lowVersion,
    required this.url,
    required this.platform,
    required this.content,
    required this.isForce,
  });

  factory VersionModel.fromJson(Map<String, dynamic> json) {
    return VersionModel(
      version: json['version'],
      lowVersion: json['lowVersion'],
      url: json['url'],
      platform: json['platform'],
      content: json['content'],
      isForce: json['is_force'],
    );
  }
}
