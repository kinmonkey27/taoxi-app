import 'package:boss_im/models/team.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/keep_alive_wrapper.dart';
import 'package:boss_im/widget/list.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'team_logic.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeamPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<TeamLogic>();
  TeamPage({super.key});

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
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SafeArea(
          child: dataList(),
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

  Widget dataList() {
    return Obx(() {
      if (logic.teamModel.value == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return ListView(
        children: [
          SizedBox(height: 12.h),
          _TeamHeader(team: logic.teamModel.value!),
          _TeamTabs(logic: logic),
          // Container(
          //   height: 230.h,
          //   decoration: BoxDecoration(
          //     image: DecorationImage(
          //       image: AssetImage('assets/images/team_banner.png'),
          //       fit: BoxFit.fitWidth,
          //       alignment: Alignment.topCenter,
          //     ),
          //   ),
          //   child: Column(
          //     mainAxisAlignment: MainAxisAlignment.spaceAround,
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       Row(
          //         children: [
          //           inviteTile(logic.teamModel.value!.teamNum, '团队总数'.tr),
          //           inviteTile(logic.teamModel.value!.sonNum, '直接成员'.tr),
          //           inviteTile(logic.teamModel.value!.grandsonNum, '间接成员'.tr),
          //         ],
          //       ),
          //       Row(
          //         children: [
          //           inviteTile(logic.teamModel.value!.gmv, '团队总消费额'.tr),
          //           Expanded(
          //             flex: 2,
          //             child: SizedBox(),
          //           )
          //         ],
          //       ),
          //       Row(
          //         children: [
          //           inviteTile(logic.teamModel.value!.myGmv, '我的消费额'.tr),
          //           inviteTile(logic.teamModel.value!.sonGmv, '直接消费额'.tr),
          //           inviteTile(logic.teamModel.value!.teamGmv, '间接消费额'.tr),
          //         ],
          //       )
          //     ],
          //   ),
          // ),
          // Container(
          //   margin: EdgeInsets.symmetric(horizontal: 10.w),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(12.r),
          //   ),
          //   child: DefaultTabController(
          //     length: 2,
          //     child: Builder(
          //       builder: (context) {
          //         final tabController = DefaultTabController.of(context);
          //         tabController.addListener(() {
          //           if (!tabController.indexIsChanging) {
          //             switch (tabController.index) {
          //               case 0:
          //                 if (!logic.hasLoadedSon.value) {
          //                   logic.sonLogic.onRefresh();
          //                   logic.hasLoadedSon.value = true;
          //                 }
          //                 break;
          //               case 1:
          //                 if (!logic.hasLoadedGrandson.value) {
          //                   logic.grandsonLogic.onRefresh();
          //                   logic.hasLoadedGrandson.value = true;
          //                 }
          //                 break;
          //             }
          //           }
          //         });
          //
          //         return Container(
          //           decoration: BoxDecoration(
          //             color: Color(0xffFFFBEF),
          //             borderRadius: BorderRadius.circular(10.r),
          //           ),
          //           child: Column(
          //             children: [
          //               SizedBox(
          //                 height: 51.5.h,
          //                 child: TabBar(
          //                   indicatorColor: Color(0xffFFCD01),
          //                   dividerHeight: 0,
          //                   labelStyle: TextStyle(
          //                     fontSize: 16.w,
          //                     fontWeight: FontWeight.w600,
          //                   ),
          //                   labelColor: const Color(0xff333333),
          //                   tabs: const <Widget>[
          //                     Tab(text: '直接成员'),
          //                     Tab(text: '间接成员'),
          //                   ],
          //                 ),
          //               ),
          //               Container(
          //                 decoration: BoxDecoration(
          //                   color: Colors.white,
          //                   borderRadius: BorderRadius.circular(15.r),
          //                 ),
          //                 height: 400.h,
          //                 child: tabView(),
          //               ),
          //             ],
          //           ),
          //         );
          //       },
          //     ),
          //   ),
          // ),
        ],
      );
    });
  }
}

class _TeamHeader extends StatelessWidget {
  final TeamModel team;
  const _TeamHeader({required this.team});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/team_banner.png'),
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _row([
            _tile(team.teamNum, '团队总数'.tr),
            _tile(team.sonNum, '直接成员'.tr),
            _tile(team.grandsonNum, '间接成员'.tr),
          ]),
          _row([
            _tile(team.gmv, '团队总消费额'.tr),
            Expanded(flex: 2, child: SizedBox()),
          ]),
          _row([
            _tile(team.myGmv, '我的消费额'.tr),
            _tile(team.sonGmv, '直接消费额'.tr),
            _tile(team.teamGmv, '间接消费额'.tr),
          ]),
        ],
      ),
    );
  }

  Widget _row(List<Widget> children) => Row(children: children);

  Widget _tile(String title, String subtitle) => Expanded(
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

class _TeamTabs extends StatelessWidget {
  final TeamLogic logic;
  const _TeamTabs({required this.logic});

  @override
  Widget build(BuildContext context) {
    final tabs = ['直接成员', '间接成员'];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: Color(0xfffdfaf1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: DefaultTabController(
        length: tabs.length,
        child: Builder(builder: (context) {
          final controller = DefaultTabController.of(context);
          controller.addListener(() {
            if (!controller.indexIsChanging) {
              logic.loadTab(controller.index == 0 ? 'son' : 'grandson');
            }
          });

          final logics = [logic.sonLogic, logic.grandsonLogic];

          return Column(
            children: [
              SizedBox(
                height: 51.5.h,
                child: TabBar(
                  indicatorColor: Color(0xffFFCD01),
                  dividerHeight: 0,
                  labelStyle: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                  labelColor: const Color(0xff333333),
                  tabs: tabs.map((t) => Tab(text: t)).toList(),
                ),
              ),
              Container(
                height: 400.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: TabBarView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: logics.map((logic) {
                    return KeepAliveWrapper(
                      child: RefreshList<TeamMemberModel>(
                        logic: logic,
                        itemBuilder: _item,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _item(TeamMemberModel item, int index) => Padding(
        padding: EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 12.h),
        child: Column(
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
                            fontSize: 15.w, fontWeight: FontWeight.w600)),
                    Text(item.createdAt,
                        style: TextStyle(color: Colors.grey, fontSize: 13.w)),
                  ],
                ),
              ),
            ]),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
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
                  inviteRow(
                    '直接成员(人)'.tr,
                    '${item.sonNum}',
                  ),
                  Spacer(),
                  inviteRow(
                    '我的消费额(元)'.tr,
                    '${item.myGmv}',
                  ),
                ],
              ),
            )
          ],
        ),
      );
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
}
