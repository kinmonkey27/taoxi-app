class InviteCommissionsModel {
  final dynamic userUuid;
  final dynamic orgUuid;
  final dynamic type;
  final dynamic otherSide;
  final dynamic otherSideNum;
  final dynamic otherSideCode;
  final dynamic mark;
  final dynamic contribution;
  final dynamic updatedAt;
  final dynamic createdAt;
  final dynamic id;
  final ClientInfoModel userInfo;
  final CommissionsInfoModel userContributionInfo;

  InviteCommissionsModel({
    required this.userUuid,
    required this.orgUuid,
    required this.type,
    required this.otherSide,
    required this.otherSideNum,
    required this.otherSideCode,
    required this.mark,
    required this.contribution,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.userInfo,
    required this.userContributionInfo,
  });

  factory InviteCommissionsModel.fromJson(Map<String, dynamic> json) {
    return InviteCommissionsModel(
      userUuid: json['user_uuid'],
      orgUuid: json['org_uuid'],
      type: json['type'],
      otherSide: json['other_side'],
      otherSideNum: json['other_side_num'],
      otherSideCode: json['other_side_code'],
      mark: json['mark'] ?? '',
      contribution: json['contribution'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'],
      userInfo: ClientInfoModel.fromJson(json['userInfo']),
      userContributionInfo:
          CommissionsInfoModel.fromJson(json['userContributionInfo']),
    );
  }
}

class ClientInfoModel {
  final int uuid;
  final String email;
  final String mobile;
  final String nickname;
  final String avatar;
  final int gender;
  final int openimUid;
  final int lastPlatformUuid;
  final int lastOrgUuid;
  final String lastLangUuid;
  final int countryUuid;
  final int currenciesUuid;
  final String emailVerifiedAt;
  final int referrerUuid;
  final String referralCode;
  final int status;
  final String desc;
  final int idAuthStatus;
  final String createdAt;
  final String updatedAt;
  final int securePwdIsSeted;

  ClientInfoModel({
    required this.uuid,
    required this.email,
    required this.mobile,
    required this.nickname,
    required this.avatar,
    required this.gender,
    required this.openimUid,
    required this.lastPlatformUuid,
    required this.lastOrgUuid,
    required this.lastLangUuid,
    required this.countryUuid,
    required this.currenciesUuid,
    required this.emailVerifiedAt,
    required this.referrerUuid,
    required this.referralCode,
    required this.status,
    required this.desc,
    required this.idAuthStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.securePwdIsSeted,
  });

  factory ClientInfoModel.fromJson(Map<String, dynamic> json) {
    return ClientInfoModel(
      uuid: json['uuid'],
      email: json['email'],
      mobile: json['mobile'] ?? '',
      nickname: json['nickname'],
      avatar: json['avatar'],
      gender: json['gender'],
      openimUid: json['openim_uid'],
      lastPlatformUuid: json['last_platform_uuid'],
      lastOrgUuid: json['last_org_uuid'],
      lastLangUuid: json['last_lang_uuid'],
      countryUuid: json['country_uuid'],
      currenciesUuid: json['currencies_uuid'],
      emailVerifiedAt: json['email_verified_at'],
      referrerUuid: json['referrer_uuid'],
      referralCode: json['referral_code'],
      status: json['status'],
      desc: json['desc'] ?? '',
      idAuthStatus: json['id_auth_status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      securePwdIsSeted: json['secure_pwd_is_seted'],
    );
  }
}

class CommissionsInfoModel {
  final dynamic invite;
  final dynamic expend;
  final dynamic contribute;
  final dynamic income;
  final dynamic pledge;
  final dynamic communityPledge;
  final dynamic gradeIcon;

  CommissionsInfoModel({
    required this.invite,
    required this.expend,
    required this.contribute,
    required this.income,
    required this.pledge,
    required this.communityPledge,
    required this.gradeIcon,
  });

  factory CommissionsInfoModel.fromJson(Map<String, dynamic> json) {
    return CommissionsInfoModel(
      invite: json['invite'],
      expend: json['expend'],
      contribute: json['contribute'],
      income: json['income'],
      pledge: json['pledge'],
      communityPledge: json['community_pledge'],
      gradeIcon: json['grade_icon'],
    );
  }
}
