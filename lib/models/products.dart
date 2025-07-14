class ProductsModel {
  final int uuid;
  final String title;
  final String desc;
  final String freezeNum;
  final int freezeDays;
  final int freezeOrgLimit;
  final int inventory;
  final dynamic addRate;
  final String status;
  final String createdAt;
  final String updatedAt;
  final dynamic addNum;
  final int? canPledge;
  final dynamic discountFee;
  final dynamic speedUpDays;
  final dynamic totalFree;
  final dynamic totalNum;

  final dynamic haveNum;
  final dynamic thumb;

  ProductsModel({
    required this.uuid,
    required this.title,
    required this.desc,
    required this.freezeNum,
    required this.freezeDays,
    required this.freezeOrgLimit,
    required this.inventory,
    required this.addRate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.addNum,
    this.canPledge,
    required this.discountFee,
    required this.speedUpDays,
    required this.totalFree,
    required this.totalNum,
    required this.haveNum,
    required this.thumb,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      uuid: json['uuid'],
      title: json['title'],
      desc: json['desc'],
      freezeNum: json['freeze_num'],
      freezeDays: json['freeze_days'],
      freezeOrgLimit: json['freeze_org_limit'],
      inventory: json['inventory'],
      addRate: json['add_rate'].toString(),
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      addNum: json['add_num'].toString(),
      canPledge: json['can_pledge'],
      discountFee: json['discount_fee'],
      speedUpDays: json['speed_up_days'],
      totalFree: json['total_free'],
      totalNum: json['total_num'],
      haveNum: json['have_num'],
      thumb: json['thumb'],
    );
  }
}

class ProductsAuthModel {
  final dynamic uuid;
  final dynamic title;
  final dynamic thumb;
  final dynamic totalNum;
  final dynamic freezeDays;
  final dynamic freezeOrgLimit;
  final dynamic addNum;
  final dynamic remainingNum;
  final dynamic remainingDay;
  final dynamic isFinish;

  ProductsAuthModel({
    required this.uuid,
    required this.thumb,
    required this.title,
    required this.totalNum,
    required this.freezeDays,
    required this.freezeOrgLimit,
    required this.addNum,
    required this.remainingNum,
    required this.remainingDay,
    required this.isFinish,
  });

  factory ProductsAuthModel.fromJson(Map<String, dynamic> json) {
    return ProductsAuthModel(
      uuid: json['uuid'],
      title: json['title'],
      thumb: json['thumb'],
      totalNum: json['total_num'],
      freezeDays: json['freeze_days'],
      freezeOrgLimit: json['freeze_org_limit'],
      addNum: json['add_num'],
      remainingNum: json['remaining_num'],
      remainingDay: json['remaining_day'],
      isFinish: json['is_finish'],
    );
  }
}

class ValueAddOrderModel {
  final int uuid;
  final String orderSn;
  final int orgUuid;
  final int valueAddUuid;
  final dynamic addNum;
  final int addDays;
  final String speedUp;
  final int isFinish;
  final String fee;
  final String useValue;
  final int valueTradeNo;
  final String currency;
  final String useCurrency;
  final String payType;
  final String tradeNo;
  final String status;
  final String createdAt;
  final String updatedAt;
  final ValueAddModel valueAdd;
  final dynamic totalDayNum;
  final dynamic useDayNum;
  final dynamic remainingDayNum;
  final dynamic remainingNum;
  final dynamic totalAddNum;
  final dynamic freeNum;
  final dynamic freezeNum;

  ValueAddOrderModel({
    required this.uuid,
    required this.orderSn,
    required this.orgUuid,
    required this.valueAddUuid,
    required this.addNum,
    required this.addDays,
    required this.speedUp,
    required this.isFinish,
    required this.fee,
    required this.useValue,
    required this.valueTradeNo,
    required this.currency,
    required this.useCurrency,
    required this.payType,
    required this.tradeNo,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.valueAdd,
    required this.totalDayNum,
    required this.useDayNum,
    required this.remainingDayNum,
    required this.remainingNum,
    required this.totalAddNum,
    required this.freeNum,
    required this.freezeNum,
  });

  factory ValueAddOrderModel.fromJson(Map<String, dynamic> json) {
    return ValueAddOrderModel(
      uuid: json['uuid'],
      orderSn: json['order_sn'],
      orgUuid: json['org_uuid'],
      valueAddUuid: json['value_add_uuid'],
      addNum: json['add_num'].toString(),
      addDays: json['add_days'],
      speedUp: json['speed_up'],
      isFinish: json['is_finish'],
      fee: json['fee'],
      useValue: json['use_value'],
      valueTradeNo: json['value_trade_no'],
      currency: json['currency'],
      useCurrency: json['use_currency'],
      payType: json['pay_type'],
      tradeNo: json['trade_no'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      valueAdd: ValueAddModel.fromJson(json['value_add']),
      totalDayNum: json['total_day_num'].toString(),
      useDayNum: json['use_day_num'].toString(),
      remainingDayNum: json['remaining_day_num'].toString(),
      remainingNum: json['remaining_num'].toString(),
      totalAddNum: json['total_add_num'].toString(),
      freeNum: json['free_num'].toString(),
      freezeNum: json['freeze_num'].toString(),
    );
  }
}

class ValueAddModel {
  final int uuid;
  final String title;
  // final String desc;
  final String freezeNum;
  final int freezeDays;
  final int freezeOrgLimit;
  final int historyLimit;
  final int freezeAddDays;
  final int inventory;
  final String addRate;
  final String type;
  final String status;
  final String createdAt;
  final String updatedAt;

  ValueAddModel({
    required this.uuid,
    required this.title,
    // required this.desc,
    required this.freezeNum,
    required this.freezeDays,
    required this.freezeOrgLimit,
    required this.historyLimit,
    required this.freezeAddDays,
    required this.inventory,
    required this.addRate,
    required this.type,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ValueAddModel.fromJson(Map<String, dynamic> json) {
    return ValueAddModel(
      uuid: json['uuid'],
      title: json['title'],
      // desc: json['desc'],
      freezeNum: json['freeze_num'],
      freezeDays: json['freeze_days'],
      freezeOrgLimit: json['freeze_org_limit'],
      historyLimit: json['history_limit'],
      freezeAddDays: json['freeze_add_days'],
      inventory: json['inventory'],
      addRate: json['add_rate'],
      type: json['type'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class GiveModel {
  final String actOrgUuid;
  final String actValueOrgUuid;
  final num balanceChange;
  final num freezeChange;
  final String changeType;
  final String changeMorphUuid;
  final String balanceBefore;
  final String freezeBefore;
  final String updatedAt;
  final String createdAt;
  final String id;

  GiveModel({
    required this.actOrgUuid,
    required this.actValueOrgUuid,
    required this.balanceChange,
    required this.freezeChange,
    required this.changeType,
    required this.changeMorphUuid,
    required this.balanceBefore,
    required this.freezeBefore,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory GiveModel.fromJson(Map<String, dynamic> json) {
    return GiveModel(
      actOrgUuid: json['act_org_uuid'].toString(),
      actValueOrgUuid: json['act_value_org_uuid'].toString(),
      balanceChange: json['balance_change'] is int
          ? json['balance_change']
          : double.parse(json['balance_change'].toString()),
      freezeChange: json['freeze_change'] is int
          ? json['freeze_change']
          : double.parse(json['freeze_change'].toString()),
      changeType: json['change_type'],
      changeMorphUuid: json['change_morph_uuid'].toString(),
      balanceBefore: json['balance_before'].toString(),
      freezeBefore: json['freeze_before'].toString(),
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'].toString(),
    );
  }
}

class ProductsAuthDetailModel {
  final String title;
  final String thumb;
  final dynamic totalNum;
  final dynamic freezeDays;
  final dynamic freezeOrgLimit;
  final dynamic addNum;
  final dynamic remainingNum;
  final dynamic addDay;
  final dynamic remainingDay;

  ProductsAuthDetailModel({
    required this.title,
    required this.thumb,
    required this.totalNum,
    required this.freezeDays,
    required this.freezeOrgLimit,
    required this.addNum,
    required this.remainingNum,
    required this.addDay,
    required this.remainingDay,
  });

  factory ProductsAuthDetailModel.fromJson(Map<String, dynamic> json) {
    return ProductsAuthDetailModel(
      title: json['title'],
      thumb: json['thumb'],
      totalNum: json['total_num'],
      freezeDays: json['freeze_days'],
      freezeOrgLimit: json['freeze_org_limit'],
      addNum: json['add_num'],
      remainingNum: json['remaining_num'],
      addDay: json['add_day'],
      remainingDay: json['remaining_day'],
    );
  }
}
