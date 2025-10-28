import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/widget/divider.dart';
import 'points_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class PointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<PointsLogic>();
  final refreshController = RefreshController(initialRefresh: false);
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
      body: Container(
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 32.w, vertical: 12.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '我的喜豆'.tr,
                            style: TextStyle(
                              color: Color(0xff333333),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Obx(
                                () => Text(
                                  double.parse(
                                          user.infoModel.value!.valueOrg.total)
                                      .toStringAsFixed(2),
                                  style: TextStyle(
                                      fontSize: 32.w,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                              Image.asset(
                                'assets/images/icons/points.png',
                                width: 44.w,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 51.5.h,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/points_tab.png'),
                        ),
                      ),
                      child: TabBar(
                        indicatorColor: Color(0xffFFCD01),
                        dividerHeight: 0,
                        labelStyle: TextStyle(
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                        ),
                        labelColor: const Color(0xff333333),
                        tabs: const <Widget>[
                          Tab(text: '全部'),
                          Tab(text: '积分收入'),
                          Tab(text: '积分支出'),
                        ],
                      ),
                    ),
                    Flexible(
                      fit: FlexFit.loose,
                      child: TabBarView(
                        children: [
                          list(),
                          list(),
                          list(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -10.w,
                right: 15.w,
                child: Image.asset(
                  'assets/images/points_banner.png',
                  width: 180.w,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget list() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(15.w),
        ),
      ),
      child: ListView.separated(
        itemCount: 1,
        separatorBuilder: (context, index) => const DividerLine(),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(15.w),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '淘喜自营-洁净面膜美白保湿洁净面膜美白保湿',
                        style: TextStyle(fontSize: 14.w),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '2020-03-27 14:01:12',
                        style: TextStyle(fontSize: 12.w, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 36.w),
                Text(
                  '+5.43喜豆',
                  style: TextStyle(fontSize: 15.w, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
