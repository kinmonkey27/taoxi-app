import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'shop_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ShopPage extends StatelessWidget {
  // final user = Get.find<UserLogic>();
  // final logic = Get.find<ShopLogic>();
  final refreshController = RefreshController(initialRefresh: false);
  ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.searchPage),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17.r),
            ),
            child: Row(
              children: [
                Text(
                  '请输入搜索内容',
                  style: TextStyle(
                    fontSize: 14.w,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey,
                  ),
                ),
                const Spacer(),
                Image.asset('assets/images/icons/search.png', width: 16.w),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            // alignment: Alignment.topCenter,
            image: AssetImage('assets/images/shop_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: SmartRefresher(
            controller: refreshController,
            onRefresh: () {
              // user.getGrade();
              refreshController.refreshCompleted();
            },
            header: const WaterDropHeader(complete: Text('刷新成功')),
            child: Column(
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                  child: GestureDetector(
                    onTap: () {},
                    child: Image.asset('assets/images/shop_banner.png'),
                  ),
                ),
                // TabBar和TabBarView部分
                Expanded(
                  child: DefaultTabController(
                    length: 7,
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 10.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: TabBar(
                            splashFactory: NoSplash.splashFactory,
                            tabAlignment: TabAlignment.start,
                            isScrollable: true,
                            indicatorColor: Color(0xffFFCD01),
                            dividerHeight: 0,
                            labelStyle: TextStyle(
                              fontSize: 15.w,
                              fontWeight: FontWeight.w600,
                            ),
                            labelColor: const Color(0xff333333),
                            tabs: const <Widget>[
                              Tab(text: '全部'),
                              Tab(text: '食品'),
                              Tab(text: '日用'),
                              Tab(text: '百货'),
                              Tab(text: '数码'),
                              Tab(text: '美妆'),
                              Tab(text: '珠宝'),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              list(),
                              list(),
                              list(),
                              list(),
                              list(),
                              list(),
                              list(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget list() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.h,
          mainAxisSpacing: 10.w,
          childAspectRatio: 173 / 282,
        ),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(10.w),
        itemCount: 9,
        itemBuilder: (context, index) {
          // final item = list[index];
          return InkWell(
            onTap: () => Get.toNamed(AppRoutes.shopDetailPage),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        'assets/images/points_banner.png',
                        width: 172.w,
                        height: 172.h,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        right: 8.w,
                        bottom: 8.h,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(.4),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 3.h),
                          child: Text(
                            '131131人参与',
                            style:
                                TextStyle(fontSize: 9.w, color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    child: Text(
                      '意大利香橙夜销魂烤',
                      style: TextStyle(fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Spacer(),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: Color(0xffFFEFEC),
                      borderRadius: BorderRadius.circular(2.r),
                      border: Border.all(
                        color: Color(0x40EE0000),
                        width: .5.w, // 边框宽度
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.w, vertical: 2.h),
                          decoration: BoxDecoration(
                              color: Color(0xffFA2C18),
                              borderRadius: BorderRadius.circular(2.r)),
                          child: Text(
                            '奖励',
                            style: TextStyle(
                              fontSize: 9.w,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w),
                          child: Text(
                            '17喜豆',
                            style: TextStyle(
                              fontSize: 9.w,
                              fontWeight: FontWeight.w600,
                              color: Color(0xffFA2C18),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline, // 基线对齐！
                    textBaseline: TextBaseline.alphabetic, // 必须要有，否则报错
                    children: [
                      SizedBox(width: 10.w),
                      Text(
                        '¥',
                        style: TextStyle(
                          color: Color(0xffFA2C18),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '5699.0',
                        style: TextStyle(
                          fontSize: 20.w,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffFA2C18),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '¥3999.0',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: Color(0xff9E9E9E),
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
