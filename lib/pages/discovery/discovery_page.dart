import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sp_util/sp_util.dart';

class DiscoveryPage extends StatelessWidget {
  final user = Get.find<UserLogic>();

  DiscoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> pageList = [
      {
        "icon": "assets/images/icons/discovery_friend.png",
        "title": "partnerCircle".tr,
        "trailing": "promoteBossGetBtbReward".tr,
        "page": AppRoutes.partnerPage
      },
      {
        "icon": "assets/images/icons/discovery_post.png",
        "title": "post".tr,
        "trailing": "",
        "page": AppRoutes.postPage
      },
      {
        "icon": "assets/images/icons/discovery_news.png",
        "title": "news".tr,
        "trailing": "",
        "page": AppRoutes.newsPage
      },
      {
        "icon": "assets/images/icons/discovery_materials.png",
        "title": "materials".tr,
        "trailing": "",
        "page": AppRoutes.materialsPage
      },
      {
        "icon": "assets/images/icons/discovery_events.png",
        "title": "event".tr,
        "trailing": "bossProfile".tr,
        "page": AppRoutes.eventsPage
      },
      {
        "icon": "assets/images/icons/discovery_shop.png",
        "title": 'mall'.tr,
        "trailing": "商家招募中",
        "page": AppRoutes.webViewPage,
        "argument": {
          'title': '商城',
          // 'url': 'https://shop.bosshome.cn/h5/?token=${SpUtil.getString('token')}',
          'url':
              'http://192.168.31.170:8080/h5/?token=${SpUtil.getString('token')}',
          // 'url': 'http://test-shop.bosshome.cn/h5/?token=${SpUtil.getString('token')}',
        }
      },
    ];
    final list = [
      'assets/images/discovery_sign_bg.png',
      'assets/images/discovery_invite_bg.png'
    ];
    var indexCard = 0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              Get.toNamed(indexCard == 0
                  ? AppRoutes.btTaskPage
                  : AppRoutes.inviteFriendPage);
            },
            child: AspectRatio(
              aspectRatio: 375 / 245,
              child: Swiper(
                itemBuilder: (BuildContext context, int index) {
                  return Image.asset(list[index]);
                },
                autoplay: true,
                autoplayDelay: 5000,
                viewportFraction: 1,
                scale: 1,
                itemCount: 2,
                loop: true,
                onIndexChanged: (index) => indexCard = index,
              ),
            ),
          ),
          SafeArea(
            child: Container(
              margin: EdgeInsets.fromLTRB(16.w, 110.h, 16.w, 12.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Color(0xffffffff),
              ),
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(0, 0, 0, 4.h),
                itemExtent: 52,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: pageList.length,
                itemBuilder: (context, index) {
                  final item = pageList[index];
                  return GestureDetector(
                    onTap: () => Get.toNamed(
                      item['page'],
                      arguments: item['argument'],
                    ),
                    behavior: HitTestBehavior.translucent,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Row(
                        children: [
                          Image.asset(item['icon'], width: 32),
                          SizedBox(width: 4.w),
                          Text(item['title']),
                          Spacer(),
                          Text(
                            item['trailing'],
                            style: TextStyle(
                              fontSize: 12,
                              color: pageList.length - 1 == index
                                  ? Color(0xff427af9)
                                  : Color(0xff999999),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(width: 4.w),
                          Image.asset('assets/images/icons/navigate.png',
                              width: 12.w),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
