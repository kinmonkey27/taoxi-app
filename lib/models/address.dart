class AddressModel {
  final dynamic uuid;
  final dynamic userUuid;
  final dynamic name;
  final dynamic mobile;
  final dynamic address;
  int isCommon;
  final dynamic createdAt;
  final dynamic updatedAt;

  AddressModel({
    required this.uuid,
    required this.userUuid,
    required this.name,
    required this.mobile,
    required this.address,
    required this.isCommon,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      uuid: json['uuid'],
      userUuid: json['user_uuid'],
      name: json['name'],
      mobile: json['mobile'],
      address: json['address'],
      isCommon: json['is_common'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
