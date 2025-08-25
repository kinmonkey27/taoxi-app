part of 'app_pages.dart';

abstract class AppRoutes {
  static const splash = '/splash';
  static const ad = '/ad';
  static const loginPage = '/';
  static const registerPage = '/register_page';

  /// 主要入口
  static const home = '/home';
  static const bossPage = '/boss_page';
  static const BTBPage = '/BTB_page';
  static const discoveryPage = '/discovery_page';
  static const workPage = '/work_page';

  /// home页
  static const bulletinDetailPage = '/bulletin_detail_page';

  /// business
  static const businessPage = '/business_page';
  static const businessDetailPage = '/business_detail_page';
  static const businessApplyPage = '/business_apply_page';
  static const businessSettlementPage = '/business_settlement_page';
  static const businessMinePage = '/business_mine_page';
  static const businessResultPage = '/business_result_page';
  static const businessAmountPage = '/business_amount_page';
  static const businessPayPage = '/business_pay_page';

  static const tribePage = '/tribe_page';
  static const tribeCreatePage = '/tribe_create_page';
  static const myTribePage = '/my_tribe_page';

  /// fortune页
  static const pointsPage = '/points_page';
  static const pointsPaymentPage = '/points_payment_page';
  static const pointsTradePage = '/points_trade_page';
  static const pointsRightsPage = '/points_rights_page';
  static const pointsBaoTradePage = '/points_bao_trade_page';
  static const pointsConsumePage = '/points_consume_page';
  static const pointsBTTPage = '/points_BTT_page';
  static const bttTradePage = '/btt_trade_page';

  /// discovery页
  static const partnerPage = '/partner_page';
  static const partnerCreatePage = '/partner_create_page';
  static const createSuccessPage = '/create_success_page';

  static const materialsPage = '/materials_page';
  static const eventsPage = '/events_page';
  static const eventsDetailPage = '/events_detail_page';
  static const newsPage = '/news_page';
  static const newsDetailPage = '/news_detail_page';
  static const postPage = '/post_page';
  static const postDetailPage = '/post_detail_page';

  /// mine页
  static const feedbackPage = '/feedback_page';
  static const customerPage = '/customer_page';
  static const licensePage = '/license_page';
  static const scan = '/scan_page';

  static const productsPage = '/products_page';
  static const productsDetailPage = '/products_detail_page';

  static const settingsPage = '/settings_page';
  static const marketDetailPage = '/market_detail_page';

  static const inviteCommissionsPage = '/invite_commissions_page';
  static const vipGradePage = '/vip_grade_page';

  static const contributionPage = '/contribution_page';
  static const inviteFriendPage = '/invite_friend_page';
  static const posterPage = '/poster_page';

  static const btTaskPage = '/BT_task_page';
  static const authPage = '/auth_page';
  static const myCodePage = '/mycode_page';
  static const infoPage = '/info_page';
  static const avatarPage = '/avatar_page';
  static const nicknamePage = '/nickname_page';
  static const accountPage = '/account_page';

  /// settings页
  static const languagePage = '/language_page';
  static const protocolPage = '/protocol_page';
  static const protocolDetailPage = '/protocol_detail_page';
  static const webViewPage = '/web_view_page';
  static const paySettingsPage = '/pay_settings_page';
  static const payPasswordPage = '/pay_password_page';
  static const getPayCodePage = '/get_pay_code_page';
  static const logoffAccountPage = '/logoff_account_page';
  static const logoffDetailPage = '/logoff_detail_page';
  static const versionPage = '/version_page';
}

extension RoutesExtension on String {
  String toRoute() => '/${toLowerCase()}';
}
