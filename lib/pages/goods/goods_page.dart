import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/list.dart';
import 'package:boss_im/widget/null_page.dart';
import 'goods_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GoodsPage extends StatelessWidget {
  final logic = Get.find<GoodsLogic>();
  GoodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: GestureDetector(
          onTap: () async {
            final res = await Get.toNamed(AppRoutes.searchPage);
            print(res);
            logic.baseLogic.onRefresh();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17.r),
            ),
            child: Row(
              children: [
                Text(
                  hint('searchContent'),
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
            image: AssetImage('assets/images/shop_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Obx(
              () {
                if (logic.classList.isEmpty) {
                  return Center(child: CircularProgressIndicator());
                }
                return DefaultTabController(
                  length: logic.classList.length,
                  child: RefreshList(
                    controller: logic.baseLogic.refreshController,
                    onRefresh: logic.baseLogic.onRefresh,
                    onLoading: logic.baseLogic.onLoading,
                    child: CustomScrollView(
                      slivers: [
                        productHeader(),
                        productTab(),
                        productList(),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget productHeader() {
    return SliverToBoxAdapter(
      child: AspectRatio(
        aspectRatio: 2.38,
        child: ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          itemCount: logic.bannerList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            final item = logic.bannerList[index];
            return GestureDetector(
              onTap: () => Get.toNamed(item.link),
              child: Image.network(item.image),
            );
          },
        ),
      ),
    );
  }

  Widget productTab() {
    return Obx(() {
      return SliverAppBar(
        pinned: true,
        automaticallyImplyLeading: false,
        toolbarHeight: 56.h,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: TabBar(
            splashFactory: NoSplash.splashFactory,
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            labelPadding: EdgeInsets.symmetric(horizontal: 11.w),
            indicatorColor: Color(0xffFFCD01),
            dividerHeight: 0,
            labelStyle: TextStyle(
              fontSize: 15.w,
              fontWeight: FontWeight.w600,
            ),
            labelColor: const Color(0xff333333),
            unselectedLabelColor: const Color(0xff666666),
            onTap: (index) {
              logic.classUuid.value = logic.classList[index]['uuid'];
              logic.baseLogic.onRefresh();
            },
            tabs: logic.classList.map((item) {
              return Tab(text: item['class_title']);
            }).toList(),
          ),
        ),
      );
    });
  }

  Widget productList() {
    return Obx(() {
      final list = logic.baseLogic.list;
      return list.isNotEmpty
          ? SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.h,
                mainAxisSpacing: 10.w,
                childAspectRatio: 173 / 282,
              ),
              delegate: SliverChildBuilderDelegate(
                childCount: list.length,
                (context, index) {
                  final item = list[index];
                  return InkWell(
                    onTap: () => logic.getDetail(item.uuid),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            item.goodThumb,
                            height: 172.h,
                            width: double.infinity,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: Text(
                              item.goodName,
                              style: TextStyle(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Spacer(),
                          Row(
                            children: [
                              SizedBox(width: 10.w),
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xffFFEFEC),
                                  borderRadius: BorderRadius.circular(2.r),
                                  border: Border.all(
                                    color: Color(0x40EE0000),
                                    width: .5.w,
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
                                          borderRadius:
                                              BorderRadius.circular(2.r)),
                                      child: Text(
                                        'shop.reward'.tr,
                                        style: TextStyle(
                                          fontSize: 9.w,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 6.w),
                                      child: Text(
                                        '${item.givePoint} ${'shop.points'.tr}',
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
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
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
                                '${item.goodPrice}',
                                style: TextStyle(
                                  fontSize: 20.w,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xffFA2C18),
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                '¥${item.linePrice}',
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
            )
          : SliverToBoxAdapter(
              child: SizedBox(
                height: 400.h,
                child: NullPage(),
              ),
            );
    });
  }
}
