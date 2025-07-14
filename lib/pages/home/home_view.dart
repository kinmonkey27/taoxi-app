import 'package:boss_im/models/data.dart';
import 'package:boss_im/pages/discovery/discovery_page.dart';
import 'package:boss_im/pages/BTB/points_page.dart';
import 'package:boss_im/pages/boss/boss_page.dart';
import 'package:boss_im/pages/work/work_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'home_logic.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final logic = Get.find<HomeLogic>();
  final _page = [
    BossPage(),
    PointsPage(),
    const DiscoveryPage(),
    WorkPage(),
  ];
  final List<Map<String, dynamic>> data = [
    {
      'icon': 'assets/images/icons/tabBar_home.png',
      'activeIcon': 'assets/images/icons/tabBar_home_change.png',
      'title': 'BOSS'
    },
    {
      'icon': 'assets/images/icons/tabBar_BTB.png',
      'activeIcon': 'assets/images/icons/tabBar_BTB_change.png',
      'title': '积分'
    },
    {
      'icon': 'assets/images/icons/tabBar_discovery.png',
      'activeIcon': 'assets/images/icons/tabBar_discovery_change.png',
      'title': '发现'
    },
    {
      'icon': 'assets/images/icons/tabBar_mine.png',
      'activeIcon': 'assets/images/icons/tabBar_mine_change.png',
      'title': '我的'
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: _page[logic.index.value],
          bottomNavigationBar: Material(
            elevation: 16,
            child: BottomNavigationBar(
              onTap: (index) => logic.index.value = index,
              backgroundColor: const Color(0xffffffff),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.black,
              selectedLabelStyle: TextStyle(fontSize: 11.w),
              currentIndex: logic.index.value,
              items: data.map((item) {
                return BottomNavigationBarItem(
                  icon: Image.asset(
                    item['icon'],
                    width: 30.w,
                    height: 30.h,
                  ),
                  activeIcon: Image.asset(
                    item['activeIcon'] ?? item['icon'],
                    width: 30.w,
                    height: 30.h,
                  ),
                  label: item['title'],
                );
              }).toList(),
            ),
          ),
        ));
  }
}
