part of 'app_pages.dart';

abstract class AppRoutes {
  static const splash = '/splash';
  static const ad = '/ad';
  static const loginPage = '/';
  static const registerPage = '/register_page';

  /// 主要入口
  static const home = '/home';

  static const goodsPage = '/goods_page';
  static const goodsDetailPage = '/goods_detail_page';
  static const searchPage = '/search_page';

  /// discovery页
  static const discoveryPage = '/discovery_page';

  /// mine页
  static const minePage = '/mine_page';

  static const feedbackPage = '/feedback_page';

  static const teamPage = '/team_page';

  static const memberPage = '/member_page';

  static const invitePage = '/invite_page';

  static const pointsPage = '/points_page';

  static const taskPage = '/task_page';

  static const orderPage = '/order_page';
  static const orderDetailPage = '/order_detail_page';
  static const orderCreatePage = '/order_create_page';
  static const orderResultPage = '/order_result_page';

  static const goodsPointPage = '/goods_points_page';
  static const goodsPointDetailPage = '/goods_points_detail_page';

  static const orderPointsPage = '/order_points_page';
  static const orderPointsDetailPage = '/order_points_detail_page';
  static const orderPointsCreatePage = '/order_points_create_page';
  static const orderPointsResultPage = '/order_points_result_page';

  static const addressPage = '/address_page';
  static const addressDetailPage = '/address_detail_page';

  static const infoPage = '/info_page';
  static const avatarPage = '/avatar_page';
  static const nicknamePage = '/nickname_page';
  static const accountPage = '/account_page';

  /// settings页
  static const settingsPage = '/settings_page';

  static const languagePage = '/language_page';
  static const protocolPage = '/protocol_page';
  static const protocolDetailPage = '/protocol_detail_page';
  static const webViewPage = '/web_view_page';

  static const logoffAccountPage = '/logoff_account_page';
  static const logoffDetailPage = '/logoff_detail_page';
  static const versionPage = '/version_page';
}

extension RoutesExtension on String {
  String toRoute() => '/${toLowerCase()}';
}
