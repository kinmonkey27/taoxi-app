part of 'app_pages.dart';

abstract class AppRoutes {
  static const splash = '/splash';
  static const ad = '/ad';
  static const loginPage = '/';
  static const registerPage = '/register_page';

  /// 主要入口
  static const home = '/home';
  static const bossPage = '/boss_page';
  static const discoveryPage = '/discovery_page';
  static const minePage = '/mine_page';

  /// home页
  static const bulletinDetailPage = '/bulletin_detail_page';

  static const tribePage = '/tribe_page';
  static const tribeCreatePage = '/tribe_create_page';
  static const myTribePage = '/my_tribe_page';

  /// discovery页
  static const materialsPage = '/materials_page';
  static const newsPage = '/news_page';
  static const newsDetailPage = '/news_detail_page';
  static const postPage = '/post_page';
  static const postDetailPage = '/post_detail_page';

  /// mine页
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

  static const shopPage = '/shop_page';
  static const shopPointPage = '/shop_points_page';
  static const shopDetailPage = '/shop_detail_page';
  static const searchPage = '/search_page';
  static const searchResultPage = '/search_result_page';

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
