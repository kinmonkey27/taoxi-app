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
    'transfers': 'transfer',
    'sign': 'checkIn',
    'valueAdd': 'computingPowerPack',
    'valueAddGive': 'computingPowerPack',
    'valueAddFinish': 'computingPowerPack',
    'commission': 'reward',
    'parentCommission': 'referralReward',
    'personalCommission': 'communityReward',
    'teamCommission': 'channelReward',
    'valueAddGiveArea': 'hashratePackageReward',
    'userIdentityAuthTask': 'realNameVerification',
    'inviteFriendTask': 'inviteFriendsTask',
    'changeAvatarTask': 'changeAvatarTask',
    'viewPartnerTask': 'viewPartnerCenterTask',
    'buyValueTask': 'buyBTTask',
    'transfersValueTask': 'btTransferTask',
    'momentGive': 'postPartnerCircle',
    'playGame': 'gameTicket',
    'playGameGive': 'gameReward',
    'otcFreezeBt': 'frozenBtb',
    'otcFreeBt': 'releaseBTB',
    'otcTradeSuccess': 'tradeSuccess',
    'otcTradeFail': 'tradeFailed',
    'areaLeaderShare': 'communityLeaderDividend',
    'aliveAdd': 'btbGrowthPlanRightsIssued',
    'aliveIn': 'btbGrowthPlanDeposit',
    'aliveOut': 'btbGrowthPlanWithdraw',
    'aliveOutDo': 'btbGrowthPlanWithdrawing',
  };

  static String getLabel(String type) {
    return labels[type] ?? type;
  }
}
