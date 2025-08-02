class OrgModel {
  final int uuid;
  final int ownerUserUuid;
  final int openimUid;
  final int numberId;
  final String avatar;
  final String title;
  final String desc;
  final String type;
  final int featureSort;
  final int status;
  final int followNum;
  final String createdAt;
  final String updatedAt;

  // 默认构造函数
  OrgModel({
    required this.uuid,
    required this.ownerUserUuid,
    required this.openimUid,
    required this.numberId,
    required this.avatar,
    required this.title,
    required this.desc,
    required this.type,
    required this.featureSort,
    required this.status,
    required this.followNum,
    required this.createdAt,
    required this.updatedAt,
  });

  // 工厂构造函数，用于从 JSON 创建 Org 实例
  factory OrgModel.fromJson(Map<String, dynamic> json) {
    return OrgModel(
      uuid: json['uuid'],
      ownerUserUuid: json['owner_user_uuid'],
      openimUid: json['openim_uid'],
      numberId: json['number_id'],
      avatar: json['avatar'],
      title: json['title'],
      desc: json['desc'],
      type: json['type'],
      featureSort: json['feature_sort'],
      status: json['status'],
      followNum: json['follow_num'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class GradeModel {
  final int uuid;
  final String grade;
  final String desc;
  final String thumb;
  final dynamic minPledge;
  final dynamic minContribution;
  final dynamic commissionRate;
  final dynamic discount;
  final dynamic directCommissionRate;
  final String createdAt;
  final String updatedAt;

  GradeModel({
    required this.uuid,
    required this.grade,
    required this.desc,
    required this.thumb,
    required this.minPledge,
    required this.minContribution,
    required this.commissionRate,
    required this.discount,
    required this.directCommissionRate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      uuid: json['uuid'],
      grade: json['grade'],
      desc: json['desc'],
      thumb: json['thumb'],
      minPledge: json['min_pledge'],
      minContribution: json['min_contribution'],
      commissionRate: json['commission_rate'],
      discount: json['discount'],
      directCommissionRate: json['direct_commission_rate'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OrgValueModel {
  final int uuid;
  final int orgUuid;
  final String balance;
  final String bttBalance;
  final String shopBalance;
  final String freeze;
  final int status;
  final String comment;
  final String createdAt;
  final String updatedAt;
  final dynamic pledgeAddNum;
  final dynamic freezeTotal;
  final dynamic pledgeTotal;
  final dynamic total;

  OrgValueModel({
    required this.uuid,
    required this.orgUuid,
    required this.balance,
    required this.bttBalance,
    required this.shopBalance,
    required this.freeze,
    required this.status,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
    required this.pledgeAddNum,
    required this.freezeTotal,
    required this.pledgeTotal,
    required this.total,
  });

  factory OrgValueModel.fromJson(Map<String, dynamic> json) {
    return OrgValueModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      balance: json['balance'],
      bttBalance: json['btt_balance'],
      shopBalance: json['shop_balance'],
      freeze: json['freeze'],
      status: json['status'],
      comment: json['comment'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      pledgeAddNum: json['pledge_add_num'],
      freezeTotal: json['freeze_total'],
      pledgeTotal: json['pledge_total'],
      total: json['total'].toString(),
    );
  }
}

class TargetModel {
  final dynamic rate;
  final dynamic nextNum;

  TargetModel({
    required this.rate,
    required this.nextNum,
  });

  factory TargetModel.fromJson(Map<String, dynamic> json) {
    return TargetModel(
      rate: json['rate'],
      nextNum: json['nextNum'],
    );
  }
}

class GradeInfoModel {
  final int uuid;
  final int orgUuid;
  final int gradeUuid;
  final String nextTitle;
  final TargetModel nextContribution;
  final TargetModel nextPledge;
  final GradeModel chooseGradeInfo;

  GradeInfoModel({
    required this.uuid,
    required this.orgUuid,
    required this.gradeUuid,
    required this.nextTitle,
    required this.nextContribution,
    required this.nextPledge,
    required this.chooseGradeInfo,
  });

  factory GradeInfoModel.fromJson(Map<String, dynamic> json) {
    return GradeInfoModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      gradeUuid: json['grade_uuid'],
      nextTitle: json['next_title'],
      nextContribution: TargetModel.fromJson(json['nextContribution']),
      nextPledge: TargetModel.fromJson(json['nextPledge']),
      chooseGradeInfo: GradeModel.fromJson(json['choose_grade_info']),
    );
  }
}

class EquivalentOrgModel {
  final int uuid;
  final int orgUuid;
  final dynamic balance;
  final dynamic btg;
  final dynamic status;
  final String comment;
  final DateTime createdAt;
  final DateTime updatedAt;

  EquivalentOrgModel({
    required this.uuid,
    required this.orgUuid,
    required this.balance,
    required this.btg,
    required this.status,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EquivalentOrgModel.fromJson(Map<String, dynamic> json) {
    return EquivalentOrgModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      balance: json['balance'].toString(),
      btg: json['btg'].toString(),
      status: json['status'],
      comment: json['comment'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class OrgInfoModel {
  final int uuid;
  final int orgUuid;
  final int gradeUuid;
  final dynamic contribute;
  final dynamic invite;
  final dynamic communityInvite;
  final dynamic pledge;
  final dynamic communityPledge;
  final dynamic expend;
  final dynamic income;
  final String createdAt;
  final String updatedAt;
  final dynamic gradeNextNum;
  final dynamic gradeComeIn;
  final dynamic todayComeIn;
  final dynamic isCombinedFounder;
  final dynamic isCombinedCelebrity;
  final dynamic orgNum;
  final dynamic equivalentComeIn;
  final String nextTitle;
  final GradeModel gradeInfo;
  final OrgModel org;
  final OrgValueModel valueOrg;
  final EquivalentOrgModel equivalentOrg;
  final TargetModel nextContribution;
  final TargetModel nextPledge;
  final TargetModel nextGrade;

  OrgInfoModel({
    required this.uuid,
    required this.orgUuid,
    required this.gradeUuid,
    required this.contribute,
    required this.invite,
    required this.communityInvite,
    required this.pledge,
    required this.communityPledge,
    required this.expend,
    required this.income,
    required this.createdAt,
    required this.updatedAt,
    required this.gradeInfo,
    required this.gradeNextNum,
    required this.gradeComeIn,
    required this.todayComeIn,
    required this.isCombinedFounder,
    required this.isCombinedCelebrity,
    required this.orgNum,
    required this.equivalentComeIn,
    required this.nextTitle,
    required this.org,
    required this.valueOrg,
    required this.nextContribution,
    required this.nextPledge,
    required this.nextGrade,
    required this.equivalentOrg,
  });

  factory OrgInfoModel.fromJson(Map<String, dynamic> json) {
    return OrgInfoModel(
      uuid: json['uuid'],
      orgUuid: json['org_uuid'],
      gradeUuid: json['grade_uuid'],
      contribute: json['contribute'],
      invite: json['invite'].toString(),
      communityInvite: json['community_invite'].toString(),
      pledge: json['pledge'],
      communityPledge: json['community_pledge'].toString(),
      expend: json['expend'],
      income: json['income'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      gradeNextNum: json['grade_next_num'],
      gradeComeIn: json['grade_come_in'],
      todayComeIn: json['today_come_in'],
      isCombinedFounder: json['is_combined_founder'],
      isCombinedCelebrity: json['is_combined_celebrity'],
      orgNum: json['org_num'],
      equivalentComeIn: json['equivalent_come_in'].toString(),
      nextTitle: json['next_title'],
      gradeInfo: GradeModel.fromJson(json['grade_info']),
      org: OrgModel.fromJson(json['org']),
      equivalentOrg: EquivalentOrgModel.fromJson(json['equivalent_org']),
      valueOrg: OrgValueModel.fromJson(json['value_org']),
      nextContribution: TargetModel.fromJson(json['nextContribution']),
      nextPledge: TargetModel.fromJson(json['nextPledge']),
      nextGrade: TargetModel.fromJson(json['nextGrade']),
    );
  }
}
