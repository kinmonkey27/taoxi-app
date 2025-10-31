class PointsModel {
  final dynamic changeType;
  final dynamic balanceChange;
  final dynamic createdAt;

  PointsModel({
    required this.changeType,
    required this.balanceChange,
    required this.createdAt,
  });

  factory PointsModel.fromJson(Map<String, dynamic> json) {
    return PointsModel(
      changeType: json['changeType'],
      balanceChange: json['balanceChange'],
      createdAt: json['created_at'],
    );
  }
}
