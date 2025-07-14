class UserModel {
  final int uuid;
  final String email;
  final String mobile;
  final String nickname;
  final String avatar;
  final int openimUid;
  final String referralCode;
  final int securePwdIsSeted;
  final int idAuthStatus;
  final int numberId;
  final int orgUuid;

  UserModel({
    required this.uuid,
    required this.email,
    required this.mobile,
    required this.nickname,
    required this.avatar,
    required this.openimUid,
    required this.referralCode,
    required this.securePwdIsSeted,
    required this.idAuthStatus,
    required this.numberId,
    required this.orgUuid,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['uuid'],
      email: json['email'],
      mobile: json['mobile'],
      nickname: json['nickname'],
      avatar: json['avatar'],
      openimUid: json['openim_uid'],
      referralCode: json['referral_code'],
      securePwdIsSeted: json['secure_pwd_is_seted'],
      idAuthStatus: json['id_auth_status'],
      numberId: json['number_id'],
      orgUuid: json['org_uuid'],
    );
  }
}
