import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:boss_im/pages/business/business_page.dart';
import 'package:boss_im/pages/discovery/discovery_page.dart';
import 'package:boss_im/pages/boss/boss_page.dart';
import 'package:boss_im/pages/tribe/tribe_page.dart';
import 'package:boss_im/pages/work/work_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'home_logic.dart';

class HomePage extends StatelessWidget {
  final logic = Get.find<HomeLogic>();
  final boss = Get.find<BossLogic>();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final List<Map<String, dynamic>> pagesData = [
        {
          'icon': 'assets/images/icons/tabBar_home.png',
          'activeIcon': 'assets/images/icons/tabBar_home_change.png',
          'label': 'boss'.tr,
          'page': BossPage(),
          'badgeCount': boss.unreadTotal.value,
        },
        {
          'icon': 'assets/images/icons/tabBar_shop.png',
          'activeIcon': 'assets/images/icons/tabBar_shop_change.png',
          'label': '商城'.tr,
          'page': BusinessPage(),
          'badgeCount': 0,
        },
        {
          'icon': 'assets/images/icons/tabBar_tribe.png',
          'activeIcon': 'assets/images/icons/tabBar_tribe_change.png',
          'label': '部落'.tr,
          'page': const TribePage(),
          'badgeCount': 0,
        },
        {
          'icon': 'assets/images/icons/tabBar_discovery.png',
          'activeIcon': 'assets/images/icons/tabBar_discovery_change.png',
          'label': 'discover'.tr,
          'page': const DiscoveryPage(),
          'badgeCount': 0,
        },
        {
          'icon': 'assets/images/icons/tabBar_mine.png',
          'activeIcon': 'assets/images/icons/tabBar_mine_change.png',
          'label': 'myProfile'.tr,
          'page': WorkPage(),
          'badgeCount': 0,
        },
      ];
      return Scaffold(
        body: pagesData[logic.index.value]['page'],
        bottomNavigationBar: Material(
          elevation: 16,
          child: BottomNavigationBar(
            onTap: (index) => logic.index.value = index,
            backgroundColor: const Color(0xffffffff),
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.black,
            selectedLabelStyle: TextStyle(fontSize: 11.w),
            currentIndex: logic.index.value,
            items: pagesData.map((item) {
              return BottomNavigationBarItem(
                icon: item['badgeCount'] > 0
                    ? Badge.count(
                        count: item['badgeCount'],
                        backgroundColor: Color(0xffe94830),
                        child: Image.asset(item['icon'],
                            width: 30.w, height: 30.h),
                      )
                    : Image.asset(item['icon'], width: 30.w, height: 30.h),
                activeIcon: item['badgeCount'] > 0
                    ? Badge.count(
                        count: item['badgeCount'],
                        backgroundColor: Color(0xffe94830),
                        child: Image.asset(item['activeIcon'],
                            width: 30.w, height: 30.h),
                      )
                    : Image.asset(item['activeIcon'],
                        width: 30.w, height: 30.h),
                label: item['label'],
              );
            }).toList(),
          ),
        ),
      );
    });
  }
}
