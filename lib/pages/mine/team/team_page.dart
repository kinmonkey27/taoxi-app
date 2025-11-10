import 'package:boss_im/widget/button.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/list.dart';
import 'package:boss_im/widget/null_page.dart';
import 'package:flutter/material.dart';
import 'team_logic.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeamPage extends StatelessWidget {
  final logic = Get.find<TeamLogic>();
  TeamPage({super.key});
  late final model = logic.teamModel.value!;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('我的团队'.tr),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/team_bg.png'),
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: Obx(
            () {
              if (logic.teamModel.value == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return DefaultTabController(
                length: logic.tabList.length,
                child: RefreshList(
                  controller: logic.baseLogic.refreshController,
                  onRefresh: logic.baseLogic.onRefresh,
                  onLoading: logic.baseLogic.onLoading,
                  child: CustomScrollView(
                    slivers: [
                      header(),
                      tab(),
                      productList(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Material(
        elevation: 16,
        child: ConfirmButton(
          text: '邀请成员'.tr,
          onPressed: () => Get.toNamed(AppRoutes.invitePage),
        ),
      ),
    );
  }

  Widget header() {
    return SliverToBoxAdapter(
      child: Container(
        height: 230.h,
        padding: EdgeInsets.symmetric(vertical: 16.h),
        margin: EdgeInsets.fromLTRB(0, 16.h, 0, 4.h),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/team_banner.png'),
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                inviteColumn(model.teamNum, '团队总数'.tr),
                inviteColumn(model.sonNum, '直接成员'.tr),
                inviteColumn(model.grandsonNum, '间接成员'.tr),
              ],
            ),
            Row(
              children: [
                inviteColumn(model.teamGmv, '团队总消费额'.tr),
                Expanded(flex: 2, child: SizedBox()),
              ],
            ),
            Row(
              children: [
                inviteColumn(model.myGmv, '我的消费额'.tr),
                inviteColumn(model.gmv, '直接消费额'.tr),
                inviteColumn(model.sonGmv, '间接消费额'.tr),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget tab() {
    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        height: 50.h,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: Color(0xfffefaf0),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(12.r),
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
          onTap: (index) {
            logic.type.value = logic.tabList[index]['value']!;
            logic.baseLogic.onRefresh();
          },
          tabs: logic.tabList.map((item) {
            return Tab(text: item['name']);
          }).toList(),
        ),
      ),
    );
  }

  Widget productList() {
    return Obx(() {
      final list = logic.baseLogic.list;
      return list.isNotEmpty
          ? SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: list.length,
                (context, index) {
                  final item = list[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    padding: EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 12.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(22.w),
                            child: Image.network(item.avatar,
                                height: 36.w, width: 36.w, fit: BoxFit.cover),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.nickname,
                                    style: TextStyle(
                                        fontSize: 15.w,
                                        fontWeight: FontWeight.w600)),
                                Text(item.createdAt,
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 13.w)),
                              ],
                            ),
                          ),
                        ]),
                        SizedBox(height: 8.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Color(0xfff7f7f7),
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [Color(0x40D8D8D8), Color(0x00D8D8D8)],
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              inviteRow('直接成员(人)'.tr, '${item.sonNum}'),
                              Spacer(),
                              inviteRow('我的消费额(元)'.tr, '${item.myGmv}'),
                            ],
                          ),
                        ),
                        if (list.length - 1 != index)
                          Divider(color: Colors.grey[100])
                      ],
                    ),
                  );
                },
              ),
            )
          : SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                height: 320.h,
                child: NullPage(),
              ),
            );
    });
  }

  Widget inviteRow(String title, String subtitle) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(color: Color(0xff9E9E9E), fontSize: 12.w),
        ),
        SizedBox(width: 8.w),
        Text(
          subtitle,
          style: TextStyle(fontSize: 20.w, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget inviteColumn(String title, String subtitle) => Expanded(
        child: Column(
          children: [
            Text(subtitle,
                style: TextStyle(color: Colors.grey, fontSize: 12.w)),
            SizedBox(height: 4.h),
            Text(title,
                style: TextStyle(fontSize: 22.w, fontWeight: FontWeight.w600)),
          ],
        ),
      );
}
