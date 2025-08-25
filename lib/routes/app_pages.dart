import 'package:boss_im/components/scan_page.dart';
import 'package:boss_im/pages/settings/account/account_page.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_account_page.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_binding.dart';
import 'package:boss_im/pages/settings/account/logoff/logoff_detail_page.dart';
import 'package:boss_im/pages/tribe/tribe_create_page.dart';
import 'package:boss_im/pages/tribe/tribe_page.dart';
import 'package:boss_im/pages/work/license/license_page.dart';
import 'package:boss_im/pages/work/rights/BTT_trade/BTT_trade_binding.dart';
import 'package:boss_im/pages/work/rights/BTT_trade/BTT_trade_page.dart';
import 'package:boss_im/pages/work/rights/points_bao/points_bao_binding.dart';
import 'package:boss_im/pages/work/rights/points_bao/points_bao_trade_page.dart';
import 'package:boss_im/pages/work/rights/points_binding.dart';
import 'package:boss_im/pages/work/rights/points_btt/points_BTT_binding.dart';
import 'package:boss_im/pages/work/rights/points_btt/points_BTT_page.dart';
import 'package:boss_im/pages/work/rights/points_consume/points_consume_binding.dart';
import 'package:boss_im/pages/work/rights/points_consume/points_consume_page.dart';
import 'package:boss_im/pages/work/rights/points_trade/points_payment_page.dart';
import 'package:boss_im/pages/work/rights/points_bao/points_rights_page.dart';
import 'package:boss_im/pages/work/rights/points_trade/points_trade_binding.dart';
import 'package:boss_im/pages/work/rights/points_page.dart';
import 'package:boss_im/pages/work/rights/points_trade/points_trade_page.dart';
import 'package:boss_im/pages/auth/login/login_binding.dart';
import 'package:boss_im/pages/auth/register/register_binding.dart';
import 'package:boss_im/pages/boss/bulletin_detail_page.dart';
import 'package:boss_im/pages/boss/boss_page.dart';
import 'package:boss_im/pages/work/work_page.dart';
import 'package:boss_im/pages/auth/register/register_page.dart';
import 'package:boss_im/pages/auth/login/login_page.dart';
import 'package:boss_im/pages/business/business_page.dart';
import 'package:boss_im/pages/business/module/business_amount_page.dart';
import 'package:boss_im/pages/business/module/business_apply_page.dart';
import 'package:boss_im/pages/business/module/business_detail_page.dart';
import 'package:boss_im/pages/business/module/business_mine_page.dart';
import 'package:boss_im/pages/business/module/business_pay_page.dart';
import 'package:boss_im/pages/business/module/business_result_page.dart';
import 'package:boss_im/pages/business/module/business_settlement_page.dart';
import 'package:boss_im/pages/discovery/partner/partner_page.dart';
import 'package:boss_im/pages/discovery/partner/partner_binding.dart';
import 'package:boss_im/pages/discovery/partner/create_success_page.dart';
import 'package:boss_im/pages/discovery/partner/partner_create_page.dart';
import 'package:boss_im/pages/discovery/events/events_detail_page.dart';
import 'package:boss_im/pages/discovery/events/events_page.dart';
import 'package:boss_im/pages/discovery/events/events_binding.dart';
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
import 'package:boss_im/pages/splash/ad_view.dart';
import 'package:boss_im/pages/splash/splash_binding.dart';
import 'package:boss_im/pages/splash/splash_view.dart';
import 'package:boss_im/pages/discovery/discovery_page.dart';

import 'package:boss_im/pages/work/BT_task/BT_task_binding.dart';
import 'package:boss_im/pages/work/BT_task/BT_task_page.dart';
import 'package:boss_im/pages/work/customer/customer_page.dart';
import 'package:boss_im/pages/work/feedback/feedback_page.dart';
import 'package:boss_im/pages/work/grade/contribution_page.dart';
import 'package:boss_im/pages/settings/info/info_binding.dart';
import 'package:boss_im/pages/work/invite_commissions/invite_commissions_page.dart';
import 'package:boss_im/pages/work/invite_commissions/invite_commissions_binding.dart';
import 'package:boss_im/pages/work/grade/vip_grade_page.dart';
import 'package:boss_im/pages/settings/info/module/auth_page.dart';
import 'package:boss_im/pages/settings/info/module/avatar_page.dart';
import 'package:boss_im/pages/settings/info/module/mycode_page.dart';
import 'package:boss_im/pages/settings/info/module/nickname_page.dart';
import 'package:boss_im/pages/settings/info/info_page.dart';
import 'package:boss_im/pages/work/invite_friend/invite_friend_page.dart';
import 'package:boss_im/pages/work/products/module/market_detail_page.dart';
import 'package:boss_im/pages/work/products/module/products_detail_page.dart';
import 'package:boss_im/pages/work/products/products_binding.dart';
import 'package:boss_im/pages/work/products/products_page.dart';
import 'package:boss_im/pages/settings/pay_settings/pay_password/get_pay_code_page.dart';
import 'package:boss_im/pages/settings/language/language_page.dart';
import 'package:boss_im/pages/settings/pay_settings/pay_password/pay_password_page.dart';
import 'package:boss_im/pages/settings/pay_settings/pay_settings_binding.dart';
import 'package:boss_im/pages/settings/pay_settings/pay_settings_page.dart';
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
    _pageBuilder(
      name: AppRoutes.ad,
      page: () => const AdView(),
    ),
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
      name: AppRoutes.bossPage,
      page: () => BossPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessPage,
      page: () => BusinessPage(),
    ),
    _pageBuilder(
      name: AppRoutes.discoveryPage,
      page: () => DiscoveryPage(),
    ),
    _pageBuilder(
      name: AppRoutes.workPage,
      page: () => WorkPage(),
    ),
    _pageBuilder(
      name: AppRoutes.bulletinDetailPage,
      page: () => BulletinDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsPaymentPage,
      page: () => PointsPaymentPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessDetailPage,
      page: () => BusinessDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessSettlementPage,
      page: () => BusinessSettlementPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessMinePage,
      page: () => BusinessMinePage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessResultPage,
      page: () => BusinessResultPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessApplyPage,
      page: () => BusinessApplyPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessAmountPage,
      page: () => BusinessAmountPage(),
    ),
    _pageBuilder(
      name: AppRoutes.businessPayPage,
      page: () => BusinessPayPage(),
    ),
    _pageBuilder(
      name: AppRoutes.tribePage,
      page: () => TribePage(),
    ),
    _pageBuilder(
      name: AppRoutes.tribeCreatePage,
      page: () => const TribeCreatePage(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsPage,
      page: () => PointsPage(),
      binding: PointsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsTradePage,
      page: () => const PointsTradePage(),
      binding: PointsTradeBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsRightsPage,
      page: () => PointsRightsPage(),
      binding: PointsBaoBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsBaoTradePage,
      page: () => const PointsBaoTradePage(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsConsumePage,
      page: () => const PointsConsumePage(),
      binding: PointsConsumeBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.pointsBTTPage,
      page: () => const PointsBttPage(),
      binding: PointsBttBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.bttTradePage,
      page: () => const BttTradePage(),
      binding: BttTradeBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.authPage,
      page: () => AuthPage(),
    ),
    _pageBuilder(
      name: AppRoutes.myCodePage,
      page: () => MyCodePage(),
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
      name: AppRoutes.customerPage,
      page: () => const CustomerPage(),
    ),
    _pageBuilder(
      name: AppRoutes.licensePage,
      page: () => const LicensePage(),
    ),
    _pageBuilder(
      name: AppRoutes.paySettingsPage,
      page: () => PaySettingsPage(),
    ),
    _pageBuilder(
      name: AppRoutes.versionPage,
      page: () => VersionPage(),
    ),
    _pageBuilder(
      name: AppRoutes.getPayCodePage,
      page: () => GetPayCodePage(),
      binding: PaySettingsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.payPasswordPage,
      page: () => PayPasswordPage(),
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
      name: AppRoutes.vipGradePage,
      page: () => VipGradePage(),
    ),
    _pageBuilder(
      name: AppRoutes.contributionPage,
      page: () => ContributionPage(),
    ),
    _pageBuilder(
      name: AppRoutes.feedbackPage,
      page: () => const FeedbackPage(),
    ),
    _pageBuilder(
      name: AppRoutes.customerPage,
      page: () => const CustomerPage(),
    ),
    _pageBuilder(
      name: AppRoutes.partnerPage,
      page: () => const PartnerPage(),
      binding: PartnerBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.partnerCreatePage,
      page: () => const PartnerCreatePage(),
    ),
    _pageBuilder(
      name: AppRoutes.createSuccessPage,
      page: () => CreateSuccessPage(),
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
      name: AppRoutes.eventsPage,
      page: () => EventsPage(),
      binding: EventsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.eventsDetailPage,
      page: () => EventsDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.productsPage,
      page: () => ProductsPage(),
      binding: ProductsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.marketDetailPage,
      page: () => MarketDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.productsDetailPage,
      page: () => const ProductsDetailPage(),
    ),
    _pageBuilder(
      name: AppRoutes.inviteCommissionsPage,
      page: () => InviteCommissionsPage(),
      binding: InviteCommissionsBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.inviteFriendPage,
      page: () => InviteFriendPage(),
    ),
    _pageBuilder(
      name: AppRoutes.btTaskPage,
      page: () => BtTaskPage(),
      binding: BtTaskBinding(),
    ),
    _pageBuilder(
      name: AppRoutes.scan,
      page: () => ScanPage(),
    ),
    _pageBuilder(
      name: AppRoutes.settingsPage,
      page: () => SettingsPage(),
    ),
  ];
}
