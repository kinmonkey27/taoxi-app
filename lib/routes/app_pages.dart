import 'package:boss_im/pages/mine/address/address_binding.dart';
import 'package:boss_im/pages/mine/address/address_detail_page.dart';
import 'package:boss_im/pages/mine/address/address_page.dart';
import 'package:boss_im/pages/mine/member/member_binding.dart';
import 'package:boss_im/pages/mine/member/member_page.dart';
import 'package:boss_im/pages/mine/order/order_binding.dart';
import 'package:boss_im/pages/mine/order/order_detail_page.dart';
import 'package:boss_im/pages/mine/order/order_page.dart';
import 'package:boss_im/pages/mine/points/points_binding.dart';
import 'package:boss_im/pages/mine/points/points_page.dart';
import 'package:boss_im/pages/mine/shop/shop_points_binding.dart';
import 'package:boss_im/pages/mine/shop/shop_points_page.dart';
import 'package:boss_im/pages/mine/team/team_binding.dart';
import 'package:boss_im/pages/mine/team/team_page.dart';
import 'package:boss_im/pages/settings/account/account_page.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_account_page.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_binding.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_detail_page.dart';
import 'package:boss_im/pages/auth/login/login_binding.dart';
import 'package:boss_im/pages/auth/register/register_binding.dart';
import 'package:boss_im/pages/boss/bulletin_detail_page.dart';
import 'package:boss_im/pages/boss/boss_page.dart';
import 'package:boss_im/pages/mine/mine_page.dart';
import 'package:boss_im/pages/auth/register/register_page.dart';
import 'package:boss_im/pages/auth/login/login_page.dart';
import 'package:boss_im/pages/discovery/materials/materials_page.dart';
import 'package:boss_im/pages/discovery/materials/materials_binding.dart';
import 'package:boss_im/pages/discovery/news/news_page.dart';
import 'package:boss_im/pages/discovery/news/news_binding.dart';
import 'package:boss_im/pages/discovery/news/news_detail_page.dart';
import 'package:boss_im/pages/discovery/post/post_page.dart';
import 'package:boss_im/pages/discovery/post/post_binding.dart';
import 'package:boss_im/pages/discovery/post/post_detail_page.dart';
import 'package:boss_im/pages/home/home_binding.dart';
import 'package:boss_im/pages/home/home_view.dart';
import 'package:boss_im/pages/shop/order/order_create_binding.dart';
import 'package:boss_im/pages/shop/order/order_create_page.dart';
import 'package:boss_im/pages/shop/order/order_result_page.dart';
import 'package:boss_im/pages/shop/search/search_binding.dart';
import 'package:boss_im/pages/shop/search/search_page.dart';
import 'package:boss_im/pages/shop/search/search_result_page.dart';
import 'package:boss_im/pages/shop/shop_binding.dart';
import 'package:boss_im/pages/shop/shop_detail/shop_detail_binding.dart';
import 'package:boss_im/pages/shop/shop_detail/shop_detail_page.dart';
import 'package:boss_im/pages/shop/shop_page.dart';
import 'package:boss_im/pages/splash/ad_view.dart';
import 'package:boss_im/pages/splash/splash_binding.dart';
import 'package:boss_im/pages/splash/splash_view.dart';
import 'package:boss_im/pages/discovery/discovery_page.dart';
import 'package:boss_im/pages/settings/info/info_binding.dart';
import 'package:boss_im/pages/mine/task/task_binding.dart';
import 'package:boss_im/pages/mine/task/task_page.dart';
import 'package:boss_im/pages/mine/feedback/feedback_page.dart';
import 'package:boss_im/pages/mine/invite/invite_page.dart';
import 'package:boss_im/pages/settings/info/module/avatar_page.dart';
import 'package:boss_im/pages/settings/info/module/nickname_page.dart';
import 'package:boss_im/pages/settings/info/info_page.dart';
import 'package:boss_im/pages/settings/language/language_page.dart';
import 'package:boss_im/pages/settings/protocol/protocol_binding.dart';
import 'package:boss_im/pages/settings/protocol/protocol_detail_page.dart';
import 'package:boss_im/pages/settings/protocol/protocol_page.dart';
import 'package:boss_im/pages/settings/version/version_page.dart';
import 'package:boss_im/pages/settings/web/web_view_binding.dart';
import 'package:boss_im/pages/settings/web/web_view_page.dart';
import 'package:boss_im/pages/settings/settings_page.dart';
import 'package:get/get.dart';
part 'app_routes.dart';

class AppPages {
  /// 左滑关闭页面用于android
  static _pageBuilder({
    required String name,
    required GetPageBuilder page,
    Bindings? binding,
    bool preventDuplicates = true,
  }) =>
      GetPage(
        name: name,
        page: page,
        binding: binding,
        transition: Transition.cupertino,
        popGesture: true,
        preventDuplicates: preventDuplicates,
      );

  static final pages = <GetPage>[
    _pageBuilder(
      name: AppRoutes.splash,
      page: () => SplashPage(),
      binding: SplashBinding(),
    ),
    // _pageBuilder(
    //   name: AppRoutes.ad,
    //   page: () => const AdView(),
    // ),
    _pageBuilder(
      name: AppRoutes.loginPage,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.registerPage,
      page: () => RegisterPage(),
      binding: RegisterBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.shopPage,
      page: () => ShopPage(),
      binding: ShopBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.searchPage,
      page: () => SearchPage(),
      binding: SearchBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.searchResultPage,
      page: () => SearchResultPage(),
    ),
    _pageBuilder(
      name: AppRoutes.bossPage,
      page: () => BossPage(),
    ),
    _pageBuilder(
      name: AppRoutes.discoveryPage,
      page: () => DiscoveryPage(),
    ),
    _pageBuilder(
      name: AppRoutes.minePage,
      page: () => MinePage(),
    ),
    _pageBuilder(
      name: AppRoutes.bulletinDetailPage,
      page: () => BulletinDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.infoPage,
      page: () => InfoPage(),
      binding: InfoBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.avatarPage,
      page: () => AvatarPage(),
    ),
    _pageBuilder(
      name: AppRoutes.nicknamePage,
      page: () => NicknamePage(),
    ),
    _pageBuilder(
      name: AppRoutes.accountPage,
      page: () => AccountPage(),
      binding: InfoBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.languagePage,
      page: () => LanguagePage(),
    ),
    _pageBuilder(
      name: AppRoutes.protocolPage,
      page: () => const ProtocolPage(),
    ),
    _pageBuilder(
      name: AppRoutes.protocolDetailPage,
      page: () => ProtocolDetailPage(),
      binding: ProtocolBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.webViewPage,
      page: () => WebViewPage(),
      binding: WebViewBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.versionPage,
      page: () => VersionPage(),
    ),
    _pageBuilder(
      name: AppRoutes.logoffAccountPage,
      page: () => LogoffAccountPage(),
      binding: LogoffBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.logoffDetailPage,
      page: () => const LogoffDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.memberPage,
      page: () => MemberPage(),
      binding: MemberBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.feedbackPage,
      page: () => const FeedbackPage(),
    ),
    _pageBuilder(
      name: AppRoutes.postPage,
      page: () => PostPage(),
      binding: PostBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.newsPage,
      page: () => NewsPage(),
      binding: NewsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.newsDetailPage,
      page: () => NewsDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.postDetailPage,
      page: () => PostDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.materialsPage,
      page: () => const MaterialsPage(),
      binding: MaterialsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.teamPage,
      page: () => TeamPage(),
      binding: TeamBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.orderPage,
      page: () => OrderPage(),
      binding: OrderBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.orderDetailPage,
      page: () => OrderDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.invitePage,
      page: () => InvitePage(),
    ),
    _pageBuilder(
      name: AppRoutes.taskPage,
      page: () => TaskPage(),
      binding: TaskBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.shopPointPage,
      page: () => ShopPointsPage(),
      binding: ShopPointsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.shopDetailPage,
      page: () => ShopDetailPage(),
      binding: ShopDetailBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.orderCreatePage,
      page: () => OrderCreatePage(),
      binding: OrderCreateBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.orderResultPage,
      page: () => OrderResultPage(),
    ),
    _pageBuilder(
      name: AppRoutes.shopDetailPage,
      page: () => ShopDetailPage(),
      binding: ShopDetailBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.addressPage,
      page: () => AddressPage(),
      binding: AddressBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsPage,
      page: () => PointsPage(),
      binding: PointsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.addressDetailPage,
      page: () => AddressDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.settingsPage,
      page: () => SettingsPage(),
    ),
  ];
}
