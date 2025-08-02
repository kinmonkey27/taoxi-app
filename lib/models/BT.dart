import 'org.dart';

class PointChangeModel {
  final dynamic id;
  final dynamic actOrgUuid;
  final dynamic actValueOrgUuid;
  final dynamic balanceChange;
  final dynamic freezeChange;
  final dynamic changeType;
  final dynamic changeMorphUuid;
  final dynamic balanceBefore;
  final dynamic freezeBefore;
  final String createdAt;
  final String updatedAt;
  final OrgModel actOrg;
  final OrgModel? morphOrg;

  PointChangeModel({
    required this.id,
    required this.actOrgUuid,
    required this.actValueOrgUuid,
    required this.balanceChange,
    required this.freezeChange,
    required this.changeType,
    required this.changeMorphUuid,
    required this.balanceBefore,
    required this.freezeBefore,
    required this.createdAt,
    required this.updatedAt,
    required this.actOrg,
    this.morphOrg,
  });

  factory PointChangeModel.fromJson(Map<String, dynamic> json) {
    return PointChangeModel(
      id: json['id'],
      actOrgUuid: json['act_org_uuid'],
      actValueOrgUuid: json['act_value_org_uuid'],
      balanceChange: json['balance_change'],
      freezeChange: json['freeze_change'],
      changeType: json['change_type'],
      changeMorphUuid: json['change_morph_uuid'],
      balanceBefore: json['balance_before'],
      freezeBefore: json['freeze_before'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      actOrg: OrgModel.fromJson(json['act_org']),
      // morphOrg: OrgModel.fromJson(json['morph_org']),
      morphOrg: json['morph_org'] != null
          ? OrgModel.fromJson(json['morph_org'])
          : null,
    );
  }
}

class RightsModel {
  final dynamic orgUuid;
  final dynamic balanceChange;
  // final dynamic freezeChange;
  final dynamic changeType;
  final dynamic changeMorphUuid;
  // final dynamic balanceBefore;
  // final dynamic freezeBefore;
  final dynamic doTimestamp;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic id;

  RightsModel({
    required this.orgUuid,
    required this.balanceChange,
    // required this.freezeChange,
    required this.changeType,
    required this.changeMorphUuid,
    // required this.balanceBefore,
    // required this.freezeBefore,
    required this.doTimestamp,
    required this.createdAt,
    required this.updatedAt,
    required this.id,
  });

  factory RightsModel.fromJson(Map<String, dynamic> json) {
    return RightsModel(
      orgUuid: json['org_uuid'] as int,
      balanceChange: json['balance_change'] as String,
      // freezeChange: json['freeze_change'] as num,
      changeType: json['change_type'] as String,
      changeMorphUuid: json['change_morph_uuid'] as int,
      // balanceBefore: (json['balance_before'] as num?)?.toDouble() ?? 0.0,
      // freezeBefore: (json['freeze_before'] as num?)?.toDouble() ?? 0.0,
      doTimestamp: json['do_timestamp'] as int,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      id: json['id'] as String,
    );
  }
}

class BTRateModel {
  final dynamic bt;
  final String usd;
  final String rmb;

  BTRateModel({required this.bt, required this.usd, required this.rmb});

  factory BTRateModel.fromJson(Map<String, dynamic> json) {
    return BTRateModel(
      bt: json['bt'].toString(),
      usd: json['usd'],
      rmb: json['rmb'],
    );
  }
}

class TradeModel {
  final dynamic id;
  final dynamic rate;
  final dynamic maxNumber;
  final dynamic minNumber;
  final dynamic dayFrequency;
  final dynamic automaticPassNumber;

  TradeModel({
    required this.id,
    required this.rate,
    required this.maxNumber,
    required this.minNumber,
    required this.dayFrequency,
    required this.automaticPassNumber,
  });

  factory TradeModel.fromJson(Map<String, dynamic> json) {
    return TradeModel(
      id: json['id'],
      rate: json['rate'],
      maxNumber: json['max_number'],
      minNumber: json['min_number'],
      dayFrequency: json['day_frequency'],
      automaticPassNumber: json['automatic_pass_number'],
    );
  }
}
