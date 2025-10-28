import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:boss_im/pages/discovery/discovery_page.dart';
import 'package:boss_im/pages/mine/mine_page.dart';
import 'package:boss_im/pages/shop/shop_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'home_logic.dart';

class HomePage extends StatelessWidget {
  final logic = Get.find<HomeLogic>();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final List<Map<String, dynamic>> pagesData = [
          {
            'icon': 'assets/images/icons/tabBar_home.png',
            'activeIcon': 'assets/images/icons/tabBar_home_change.png',
            'label': 'bottomBar.home'.tr,
            'page': ShopPage(),
            'badgeCount': 0,
          },
          // {
          //   'icon': 'assets/images/icons/tabBar_discovery.png',
          //   'activeIcon': 'assets/images/icons/tabBar_discovery_change.png',
          //   'label': 'bottomBar.discover'.tr,
          //   'page': const DiscoveryPage(),
          //   'badgeCount': 0,
          // },
          {
            'icon': 'assets/images/icons/tabBar_mine.png',
            'activeIcon': 'assets/images/icons/tabBar_mine_change.png',
            'label': 'bottomBar.me'.tr,
            'page': MinePage(),
            'badgeCount': 0,
          },
        ];
        return Scaffold(
          body: pagesData[logic.index.value]['page'],
          bottomNavigationBar: Material(
            elevation: 16,
            child: BottomNavigationBar(
              onTap: (index) => logic.index.value = index,
              backgroundColor: Colors.white,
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
      },
    );
  }
}
