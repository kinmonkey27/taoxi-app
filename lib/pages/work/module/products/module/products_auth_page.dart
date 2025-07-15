import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/null_page.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/services.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../products_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsAuthPage extends StatefulWidget {
  const ProductsAuthPage({super.key});

  @override
  State<ProductsAuthPage> createState() => _ProductsAuthPageState();
}

class _ProductsAuthPageState extends State<ProductsAuthPage>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final products = Get.find<ProductsLogic>();

  @override
  void initState() {
    _tabController = TabController(vsync: this, length: 3);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('key'), // 固定 key
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          products.refreshAuthData();
        }
      },
      child: Obx(
        () => Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/products_bg.png'),
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
          ),
          child: Column(
            children: [
              AppBar(
                backgroundColor: Color(0x00000000),
                foregroundColor: Colors.white,
                title: Text(
                  '算力中心',
                  style: TextStyle(
                    color: Color(0xffffffff),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.fromLTRB(0, 16, 0, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          formatNumber(products.unlocked.value),
                          style:
                              TextStyle(fontSize: 24, color: Color(0xffffffff)),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '已解锁奖励',
                          style:
                              TextStyle(fontSize: 12, color: Color(0xffffffff)),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          formatNumber(products.notUnlocked.value),
                          style:
                              TextStyle(fontSize: 24, color: Color(0xffffffff)),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '待解锁奖励',
                          style:
                              TextStyle(fontSize: 12, color: Color(0xffffffff)),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(10.r)),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: double.infinity,
                child: TabBar(
                  dividerHeight: 0.4,
                  dividerColor: Color(0xffF4F4F4),
                  labelStyle: const TextStyle(
                    fontSize: 15,
                    color: Color(0xff205DFF),
                  ),
                  unselectedLabelStyle: const TextStyle(
                    color: Color(0xff999999),
                  ),
                  indicatorColor: const Color(0xff205DFF),
                  controller: _tabController,
                  onTap: (index) {
                    if (index == 0) products.type.value = '';
                    if (index == 1) products.type.value = '0';
                    if (index == 2) products.type.value = '1';
                    products.refreshAuthData();
                  },
                  tabs: const <Widget>[
                    Tab(text: '全部'),
                    Tab(text: '未到期'),
                    Tab(text: '已到期'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: <Widget>[
                    Content(),
                    Content(),
                    Content(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Content extends StatelessWidget {
  final products = Get.find<ProductsLogic>();
  Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return EasyRefresh(
        onRefresh: products.refreshAuthData,
        onLoad: products.getData,
        child: Stack(
          children: [
            if (products.authData.isEmpty)
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(8)),
                ),
                margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
                child: NullPage(),
              ),
            ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              separatorBuilder: (context, index) => const DividerLine(),
              itemCount: products.authData.length,
              itemBuilder: (BuildContext context, int index) {
                final item = products.authData[index];
                bool isLast = index == products.authData.length - 1;
                return GestureDetector(
                  onTap: () async {
                    products.uuid.value = item.uuid;
                    products.infoPage.value = 1;
                    products.infoSize.value = 5;
                    await Future.wait(
                        [products.getInfo(), products.getInfoData()]);
                    await Get.toNamed(AppRoutes.productsDetailPage);
                  },
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                        decoration: BoxDecoration(
                            color: Color(0xffffffff),
                            borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(isLast ? 10.r : 0))),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Image.network(
                                  item.thumb,
                                  width: 72,
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(item.title),
                                      SizedBox(height: 16.w),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          settingsColumn(
                                            formatNumber(
                                                item.totalNum.toString()),
                                            '总解锁',
                                          ),
                                          Spacer(),
                                          settingsColumn(
                                            '${item.freezeDays}天',
                                            '有效期',
                                          ),
                                          Spacer(),
                                          settingsColumn(
                                            item.freezeOrgLimit.toString(),
                                            '持有上限',
                                          ),
                                          Spacer(),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            Container(
                              padding: EdgeInsets.fromLTRB(0, 12.h, 0, 12.h),
                              decoration: BoxDecoration(
                                color: Color(0x109FBEFB),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          formatNumber(item.addNum.toString()),
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff333333),
                                              fontSize: 16),
                                        ),
                                        Text(
                                          '已解锁BTB',
                                          style: TextStyle(
                                              color: Color(0xff999999),
                                              fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          item.remainingNum.toString(),
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff333333),
                                              fontSize: 16),
                                        ),
                                        Text(
                                          '待解锁BTB',
                                          style: TextStyle(
                                              color: Color(0xff999999),
                                              fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          formatNumber(
                                              item.remainingDay.toString()),
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Color(0xff333333),
                                              fontSize: 16),
                                        ),
                                        Text(
                                          '剩余天数',
                                          style: TextStyle(
                                              color: Color(0xff999999),
                                              fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        // top: 0,
                        right: 8.w,
                        child: item.isFinish == 0
                            ? Image.asset(
                                'assets/images/products_conducted.png',
                                width: 64.w)
                            : Image.asset('assets/images/products_finish.png',
                                width: 64.w),
                      )
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    });
  }

  Widget settingsColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xff333333),
              fontSize: 14),
        ),
        Text(
          label,
          style: TextStyle(color: Color(0xff999999), fontSize: 11),
        ),
      ],
    );
  }
}
