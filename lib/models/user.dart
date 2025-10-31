class UserModel {
  final int uuid;
  final String mobile;
  final String nickname;
  final String avatar;
  final int referrerUuid;
  final String referralCode;
  final int referrerParentUuid;
  final int status;
  final int isBuyer;
  final String createdAt;
  final String updatedAt;
  final ValueModel value;
  final GradeModel grade;
  final GrowthModel growth;

  UserModel({
    required this.uuid,
    required this.mobile,
    required this.nickname,
    required this.avatar,
    required this.referrerUuid,
    required this.referralCode,
    required this.referrerParentUuid,
    required this.status,
    required this.isBuyer,
    required this.createdAt,
    required this.updatedAt,
    required this.value,
    required this.grade,
    required this.growth,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['uuid'],
      mobile: json['mobile'],
      nickname: json['nickname'],
      avatar: json['avatar'],
      referrerUuid: json['referrer_uuid'],
      referralCode: json['referral_code'],
      referrerParentUuid: json['referrer_parent_uuid'],
      status: json['status'],
      isBuyer: json['is_buyer'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      value: ValueModel.fromJson(json['value']),
      grade: GradeModel.fromJson(json['grade']),
      growth: GrowthModel.fromJson(json['growth']),
    );
  }
}

class ValueModel {
  final int uuid;
  final int gradeUuid;
  final int balance;
  final int freeze;
  final int myGmv;
  final int gmv;
  final int sonGmv;
  final int growthTotal;
  final int growthPrevMonth;

  ValueModel({
    required this.uuid,
    required this.gradeUuid,
    required this.balance,
    required this.freeze,
    required this.myGmv,
    required this.gmv,
    required this.sonGmv,
    required this.growthTotal,
    required this.growthPrevMonth,
  });

  factory ValueModel.fromJson(Map<String, dynamic> json) {
    return ValueModel(
      uuid: json['uuid'],
      gradeUuid: json['grade_uuid'],
      balance: json['balance'],
      freeze: json['freeze'],
      myGmv: json['my_gmv'],
      gmv: json['gmv'],
      sonGmv: json['son_gmv'],
      growthTotal: json['growth_total'],
      growthPrevMonth: json['growth_prev_month'],
    );
  }
}

class GradeModel {
  final String title;
  final String titleCode;
  final String? thumb;
  final dynamic sonRate;
  final dynamic grandsonRate;
  final dynamic growthNum;
  final dynamic newGrowthNum;
  final dynamic myRate;

  GradeModel({
    required this.title,
    required this.titleCode,
    this.thumb,
    required this.sonRate,
    required this.grandsonRate,
    required this.growthNum,
    required this.newGrowthNum,
    required this.myRate,
  });

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      title: json['title'],
      titleCode: json['title_code'],
      thumb: json['thumb'],
      sonRate: json['son_rate'],
      grandsonRate: json['grandson_rate'],
      growthNum: json['growth_num'],
      newGrowthNum: json['new_growth_num'],
      myRate: json['my_rate'],
    );
  }
}

class GrowthModel {
  final int myGrowthNum;
  final int nextStepNum;
  final String nextStepTitle;
  final String nextStepTitleCode;
  final int nextStepNeedNum;
  final int nextStepNeedDay;
  final String countDate;

  GrowthModel({
    required this.myGrowthNum,
    required this.nextStepNum,
    required this.nextStepTitle,
    required this.nextStepTitleCode,
    required this.nextStepNeedNum,
    required this.nextStepNeedDay,
    required this.countDate,
  });

  factory GrowthModel.fromJson(Map<String, dynamic> json) {
    return GrowthModel(
      myGrowthNum: json['my_growth_num'],
      nextStepNum: json['next_step_num'],
      nextStepTitle: json['next_step_title'],
      nextStepTitleCode: json['next_step_title_code'],
      nextStepNeedNum: json['next_step_need_num'],
      nextStepNeedDay: json['next_step_need_day'],
      countDate: json['count_date'],
    );
  }
}

class MonthModel {
  final dynamic sonNum;
  final dynamic grandsonNum;
  final dynamic gmv;
  final dynamic sonGmv;

  MonthModel({
    required this.sonNum,
    required this.grandsonNum,
    required this.gmv,
    required this.sonGmv,
  });

  factory MonthModel.fromJson(Map<String, dynamic> json) {
    return MonthModel(
      sonNum: json['sonNum'].toString(),
      grandsonNum: json['grandsonNum'].toString(),
      gmv: json['gmv'].toString(),
      sonGmv: json['sonGmv'].toString(),
    );
  }
}
