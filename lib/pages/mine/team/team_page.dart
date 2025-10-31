import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/list.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'team_logic.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeamPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final invite = Get.find<TeamLogic>();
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
        // child: SafeArea(
        //   child: Content(),
        // ),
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
}

// class Content extends StatefulWidget {
//   const Content({super.key});
//
//   @override
//   State<Content> createState() => _ContentState();
// }
//
// class _ContentState extends State<Content> {
//   final user = Get.find<UserLogic>();
//   final logic = Get.find<TeamLogic>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       final list = logic.baseLogic.list;
//       return RefreshList(
//         controller: logic.baseLogic.refreshController,
//         onRefresh: () {
//           // user.getGrade();
//           logic.baseLogic.onRefresh();
//         },
//         onLoading: logic.baseLogic.onLoading,
//         child: ListView(
//           children: [
//             SizedBox(height: 12.h),
//             Container(
//               height: 230.h,
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/images/team_banner.png'),
//                   fit: BoxFit.fitWidth,
//                   alignment: Alignment.topCenter,
//                 ),
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   // Row(
//                   //   children: [
//                   //     inviteTile(
//                   //       user.infoModel.value?.communityInvite ?? '',
//                   //       '团队总数'.tr,
//                   //     ),
//                   //     inviteTile(
//                   //       double.parse(user.infoModel.value!.income)
//                   //           .toStringAsFixed(2),
//                   //       '直接成员'.tr,
//                   //     ),
//                   //     inviteTile(
//                   //       double.parse(user.infoModel.value!.income)
//                   //           .toStringAsFixed(2),
//                   //       '间接成员'.tr,
//                   //     ),
//                   //   ],
//                   // ),
//                   // Row(
//                   //   children: [
//                   //     inviteTile(
//                   //       user.infoModel.value?.communityInvite ?? '',
//                   //       '团队总消费额'.tr,
//                   //     ),
//                   //   ],
//                   // ),
//                   // Row(
//                   //   children: [
//                   //     inviteTile(
//                   //       user.infoModel.value?.communityInvite ?? '',
//                   //       '我的消费额'.tr,
//                   //     ),
//                   //     inviteTile(
//                   //       double.parse(user.infoModel.value!.income)
//                   //           .toStringAsFixed(2),
//                   //       '直接消费额'.tr,
//                   //     ),
//                   //     inviteTile(
//                   //       double.parse(user.infoModel.value!.income)
//                   //           .toStringAsFixed(2),
//                   //       '间接消费额'.tr,
//                   //     ),
//                   //   ],
//                   // )
//                 ],
//               ),
//             ),
//             Container(
//               margin: EdgeInsets.symmetric(horizontal: 10.w),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: DefaultTabController(
//                 length: 2,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Container(
//                       height: 51.5.h,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('assets/images/points_tab.png'),
//                         ),
//                       ),
//                       child: TabBar(
//                         indicatorColor: Color(0xffFFCD01),
//                         dividerHeight: 0,
//                         labelStyle: TextStyle(
//                           fontSize: 16.w,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         labelColor: const Color(0xff333333),
//                         tabs: const <Widget>[
//                           Tab(text: '全部'),
//                           Tab(text: '积分收入'),
//                         ],
//                       ),
//                     ),
//                     // TabBarView(
//                     //   physics: const NeverScrollableScrollPhysics(),
//                     //   children: [
//                     //     ListView.separated(
//                     //       shrinkWrap: true,
//                     //       physics: const NeverScrollableScrollPhysics(),
//                     //       separatorBuilder: (context, index) =>
//                     //           const DividerLine(),
//                     //       itemCount: list.length,
//                     //       itemBuilder: (BuildContext context, int index) {
//                     //         final item = list[index];
//                     //         return Container(
//                     //           padding:
//                     //               EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 12.h),
//                     //           child: Column(
//                     //             children: [
//                     //               Row(
//                     //                 children: [
//                     //                   ClipRRect(
//                     //                     borderRadius:
//                     //                         BorderRadius.circular(22.w),
//                     //                     child: Image.network(
//                     //                       item.userInfo.avatar,
//                     //                       height: 36.w,
//                     //                       width: 36.h,
//                     //                       fit: BoxFit.cover,
//                     //                     ),
//                     //                   ),
//                     //                   SizedBox(width: 12.w),
//                     //                   Expanded(
//                     //                     child: Column(
//                     //                       crossAxisAlignment:
//                     //                           CrossAxisAlignment.start,
//                     //                       children: [
//                     //                         Text(
//                     //                           item.userInfo.nickname,
//                     //                           style: TextStyle(
//                     //                             fontWeight: FontWeight.w600,
//                     //                             fontSize: 15.w,
//                     //                           ),
//                     //                         ),
//                     //                         Text(
//                     //                           item.createdAt.toString(),
//                     //                           style: TextStyle(
//                     //                             color: Color(0xff999999),
//                     //                             fontSize: 13.w,
//                     //                           ),
//                     //                         ),
//                     //                       ],
//                     //                     ),
//                     //                   ),
//                     //                 ],
//                     //               ),
//                     //               SizedBox(height: 8.h),
//                     //               Container(
//                     //                 padding: EdgeInsets.symmetric(
//                     //                     horizontal: 12.w, vertical: 10.h),
//                     //                 decoration: BoxDecoration(
//                     //                   color: Color(0xfff7f7f7),
//                     //                   gradient: LinearGradient(
//                     //                     begin: Alignment.centerLeft,
//                     //                     end: Alignment.centerRight,
//                     //                     colors: [
//                     //                       Color(0x40D8D8D8),
//                     //                       Color(0x00D8D8D8),
//                     //                     ],
//                     //                   ),
//                     //                   borderRadius: BorderRadius.circular(8.r),
//                     //                 ),
//                     //                 child: Row(
//                     //                   children: [
//                     //                     inviteRow(
//                     //                       '直接成员(人)'.tr,
//                     //                       item.userContributionInfo.pledge
//                     //                           .toString(),
//                     //                     ),
//                     //                     Spacer(),
//                     //                     inviteRow(
//                     //                       '我的消费额'.tr,
//                     //                       item.userContributionInfo.invite
//                     //                           .toString(),
//                     //                     ),
//                     //                   ],
//                     //                 ),
//                     //               ),
//                     //             ],
//                     //           ),
//                     //         );
//                     //       },
//                     //     ),
//                     //     ListView.separated(
//                     //       shrinkWrap: true,
//                     //       physics: const NeverScrollableScrollPhysics(),
//                     //       separatorBuilder: (context, index) =>
//                     //           const DividerLine(),
//                     //       itemCount: list.length,
//                     //       itemBuilder: (BuildContext context, int index) {
//                     //         final item = list[index];
//                     //         return Container(
//                     //           padding:
//                     //               EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 12.h),
//                     //           child: Column(
//                     //             children: [
//                     //               Row(
//                     //                 children: [
//                     //                   ClipRRect(
//                     //                     borderRadius:
//                     //                         BorderRadius.circular(22.w),
//                     //                     child: Image.network(
//                     //                       item.userInfo.avatar,
//                     //                       height: 36.w,
//                     //                       width: 36.h,
//                     //                       fit: BoxFit.cover,
//                     //                     ),
//                     //                   ),
//                     //                   SizedBox(width: 12.w),
//                     //                   Expanded(
//                     //                     child: Column(
//                     //                       crossAxisAlignment:
//                     //                           CrossAxisAlignment.start,
//                     //                       children: [
//                     //                         Text(
//                     //                           item.userInfo.nickname,
//                     //                           style: TextStyle(
//                     //                             fontWeight: FontWeight.w600,
//                     //                             fontSize: 15.w,
//                     //                           ),
//                     //                         ),
//                     //                         Text(
//                     //                           item.createdAt.toString(),
//                     //                           style: TextStyle(
//                     //                             color: Color(0xff999999),
//                     //                             fontSize: 13.w,
//                     //                           ),
//                     //                         ),
//                     //                       ],
//                     //                     ),
//                     //                   ),
//                     //                 ],
//                     //               ),
//                     //               SizedBox(height: 8.h),
//                     //               Container(
//                     //                 padding: EdgeInsets.symmetric(
//                     //                     horizontal: 12.w, vertical: 10.h),
//                     //                 decoration: BoxDecoration(
//                     //                   color: Color(0xfff7f7f7),
//                     //                   gradient: LinearGradient(
//                     //                     begin: Alignment.centerLeft,
//                     //                     end: Alignment.centerRight,
//                     //                     colors: [
//                     //                       Color(0x40D8D8D8),
//                     //                       Color(0x00D8D8D8),
//                     //                     ],
//                     //                   ),
//                     //                   borderRadius: BorderRadius.circular(8.r),
//                     //                 ),
//                     //                 child: Row(
//                     //                   children: [
//                     //                     inviteRow(
//                     //                       '直接成员(人)'.tr,
//                     //                       item.userContributionInfo.pledge
//                     //                           .toString(),
//                     //                     ),
//                     //                     Spacer(),
//                     //                     inviteRow(
//                     //                       '我的消费额'.tr,
//                     //                       item.userContributionInfo.invite
//                     //                           .toString(),
//                     //                     ),
//                     //                   ],
//                     //                 ),
//                     //               ),
//                     //             ],
//                     //           ),
//                     //         );
//                     //       },
//                     //     ),
//                     //   ],
//                     // ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     });
//   }
//
//   Widget inviteTile(String title, String subtitle) {
//     return Expanded(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             subtitle,
//             style: const TextStyle(color: Color(0xff999999), fontSize: 12),
//           ),
//           SizedBox(width: 4.h),
//           Text(
//             title,
//             style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget inviteRow(String title, String subtitle) {
//     return Row(
//       children: [
//         Text(
//           title,
//           style: TextStyle(color: Color(0xff9E9E9E), fontSize: 12.w),
//         ),
//         SizedBox(width: 8.w),
//         Text(
//           subtitle,
//           style: TextStyle(fontSize: 20.w, fontWeight: FontWeight.w500),
//         ),
//       ],
//     );
//   }
// }
