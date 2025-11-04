import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/models/point.dart';
import 'points_logic.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<PointsLogic>();

  PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('我的积分'.tr),
        actions: [
          Icon(Icons.help_outline, size: 20.w),
          SizedBox(width: 16.w),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          alignment: Alignment.topCenter,
          image: AssetImage('assets/images/points_bg.png'),
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            DefaultTabController(
              length: 3,
              child: Builder(
                builder: (context) {
                  final tabController = DefaultTabController.of(context);
                  tabController.addListener(() {
                    if (!tabController.indexIsChanging) {
                      switch (tabController.index) {
                        case 0:
                          logic.allLogic.onRefresh();
                          break;
                        case 1:
                          logic.inLogic.onRefresh();
                          break;
                        case 2:
                          logic.outLogic.onRefresh();
                          break;
                      }
                    }
                  });

                  return Column(
                    children: [
                      _buildHeader(),
                      _buildTabBar(),
                      // Expanded(child: _buildTabView()),
                    ],
                  );
                },
              ),
            ),
            Positioned(
              top: -10.w,
              right: 15.w,
              child:
                  Image.asset('assets/images/points_banner.png', width: 180.w),
            )
          ],
        ),
      ),
    );
  }

  /// 顶部“我的喜豆”区域
  Widget _buildHeader() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 32.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('我的喜豆'.tr, style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4.h),
          Row(
            children: [
              Obx(() => Text(
                    '${user.userModel.value?.value.balance ?? 0}',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff333333),
                    ),
                  )),
              Image.asset('assets/images/icons/points.png', width: 44.w),
            ],
          ),
        ],
      ),
    );
  }

  /// TabBar
  Widget _buildTabBar() {
    return Container(
      height: 51.5.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/points_tab.png'),
        ),
      ),
      child: const TabBar(
        indicatorColor: Color(0xffFFCD01),
        dividerHeight: 0,
        labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        labelColor: Color(0xff333333),
        tabs: [
          Tab(text: '全部'),
          Tab(text: '积分收入'),
          Tab(text: '积分支出'),
        ],
      ),
    );
  }

  /// Tab 内容（列表）
  // Widget _buildTabView() {
  //   final List<BaseListLogic<PointsModel>> logics = [
  //     logic.allLogic,
  //     logic.inLogic,
  //     logic.outLogic,
  //   ];
  //
  //   return TabBarView(
  //     children: logics.map((listLogic) {
  //       return Container(
  //         margin: EdgeInsets.symmetric(horizontal: 10.w),
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.vertical(
  //             bottom: Radius.circular(15.w),
  //           ),
  //         ),
  //         child: RefreshList<PointsModel>(
  //           logic: listLogic,
  //           itemBuilder: _buildListItem,
  //         ),
  //       );
  //     }).toList(),
  //   );
  // }

  /// 列表项组件
  Widget _buildListItem(PointsModel item, int index) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.changeType,
                    style: TextStyle(fontSize: 14.w),
                    overflow: TextOverflow.ellipsis),
                SizedBox(height: 4.h),
                Text(item.createdAt,
                    style: TextStyle(fontSize: 12.w, color: Colors.grey)),
              ],
            ),
          ),
          Text(
            item.balanceChange,
            style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
