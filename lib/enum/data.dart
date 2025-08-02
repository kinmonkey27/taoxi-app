import 'package:flutter/material.dart';

class BusinessEnum {
  static const Map<String, String> labels = {
    'CREATED': '审核中',
    'PUBLISHED': '已审核',
    'UNPUBLISHED': '已驳回',
  };
  static const Map<String, String> result = {
    'CREATED': '待平台审核',
    'PUBLISHED': '审核通过',
    'UNPUBLISHED': '审核不通过',
  };
  static const Map<String, Color> colors = {
    'DRAFT': Colors.orange,
    'PUBLISHED': Colors.green,
    'UNPUBLISHED': Colors.red,
  };

  static String getLabel(String type) {
    return labels[type] ?? type;
  }

  static String getResult(String type) {
    return labels[type] ?? type;
  }

  static Color getColor(String type) {
    return colors[type] ?? Colors.grey; // 默认颜色为灰色
  }
}

class PartnerTypeEnum {
  static const Map<String, String> labels = {
    'DRAFT': 'pendingReview',
    'PUBLISHED': 'reviewed',
    'UNPUBLISHED': 'rejected',
  };

  static String getLabel(String type) {
    return labels[type] ?? type;
  }
}

class PointsTypeEnum {
  static const Map<String, String> labels = {
    'transfers': '转账',
    'sign': '签到',
    'valueAdd': '算力包',
    'valueAddGive': '算力包',
    'valueAddFinish': '算力包',
    'freeCombinedFounder': '联合创始人',
    'combinedFounderCommission': '联合创始人',
    'combinedFounderAreaCommission': '联合创始人',
    'commission': '奖励',
    'parentCommission': '分享奖励',
    'personalCommission': '社区奖励',
    'teamCommission': '渠道奖励',
    'valueAddGiveArea': '算力包奖励',
    'userIdentityAuthTask': '实名认证',
    'inviteFriendTask': '邀请好友任务',
    'changeAvatarTask': '修改头像任务',
    'viewPartnerTask': '浏览合伙人中心任务',
    'buyValueTask': '购买BT任务',
    'transfersValueTask': 'BT转账任务',
    'momentGive': '发布伙伴圈',
    'playGame': '玩游戏门票',
    'playGameGive': '玩游戏奖励',
    'otcFreezeBt': '冻结BTB',
    'otcFreeBt': '释放BTB',
    'otcTradeSuccess': '交易成功',
    'otcTradeFail': '交易失败',
    'areaLeaderShare': '社区团队长分红',
    'aliveAdd': 'BTB成长计划发放权益',
    'aliveIn': 'BTB成长计划存入',
    'aliveOut': 'BTB成长计划转出',
    'aliveOutDo': 'BTB成长计划转出—转出中',
    'btbChange': 'BTB兑换消费金',
    'shopOffline': '申请成为线下商家',
    'buy': '购物消费',
    'buyCancel': '订单取消',
    'buyMake': '购物制造BTT',
  };

  static String getLabel(String type) {
    return labels[type] ?? type;
  }
}
