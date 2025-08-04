import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/BT_task/BT_task_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BtTaskPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final sign = Get.find<BtTaskLogic>();
  final RefreshController refreshController =
      RefreshController(initialRefresh: false);
  BtTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('btbTaskCenter'.tr),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/BT_task_bg.png'),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SmartRefresher(
            controller: refreshController,
            onRefresh: () {
              user.getGrade();
              sign.getTask();
              sign.getSignInfo();
              refreshController.refreshCompleted();
            },
            header: const WaterDropHeader(
              complete: Icon(Icons.check, color: Colors.blue),
              waterDropColor: Colors.blue,
            ),
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              children: [
                Container(
                  margin:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/icons/BTB.png',
                            width: 18.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'myBtb'.tr,
                            style: TextStyle(
                                color: Color(0xff333333), fontSize: 14),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Obx(
                        () => Text(
                          double.parse(user.infoModel.value!.valueOrg.total)
                              .toStringAsFixed(2),
                          style: TextStyle(
                              fontSize: 30, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
                Content(),
                SizedBox(height: 12.h),
                Container(
                  padding: EdgeInsets.all(16.w),
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image.asset('assets/images/BT_task.png',
                      //     height: 16.h, fit: BoxFit.cover),
                      Text(
                        'doTasksForPoints'.tr,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SingInList(),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Content extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final sign = Get.find<BtTaskLogic>();
  Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Obx(
            () => ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
              title: RichText(
                text: TextSpan(
                  style: const TextStyle(
                      fontSize: 16, color: Color(0xff000000)), // 默认样式
                  children: <TextSpan>[
                    TextSpan(text: 'todayCheckIn'.tr),
                    TextSpan(
                      text: '+${sign.count.value}',
                      style: const TextStyle(color: Color(0xff21D111)),
                    ),
                    TextSpan(
                      text: 'btb'.tr,
                      style: const TextStyle(
                          color: Color(0xff21D111), fontSize: 12),
                    ),
                  ],
                ),
              ),
              trailing: SizedBox(
                width: 60.w,
                height: 24.h,
                child: AuthButton(
                  fontSize: 12,
                  borderRadius: 12.h,
                  read: sign.canDoSign.value,
                  text: sign.canDoSign.value ? 'checkInNow'.tr : 'signedIn'.tr,
                  onPressed: () async {
                    if (sign.canDoSign.value) {
                      if (user.userModel.value?.idAuthStatus == 0) {
                        authDialog();
                      } else {
                        sign.finishSign();
                      }
                    }
                  },
                ),
              ),
            ),
          ),
          Obx(
            () => SizedBox(
              height: 96.h,
              child: GridView.count(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                crossAxisCount: 7,
                crossAxisSpacing: 8.w,
                childAspectRatio: .2,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(
                  sign.signList.length,
                  (index) {
                    final item = sign.signList[index];
                    return Column(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (item.isOut == 0 && !sign.canDoSign.value)
                              //当天已签
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 65.h,
                                    width: 44.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffd4e5fd),
                                      borderRadius: BorderRadius.circular(22.w),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const CircleAvatar(
                                          radius: 12,
                                          backgroundImage: AssetImage(
                                              'assets/images/signed.png'),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'days'
                                              .trArgs([(index + 1).toString()]),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xff1576FF),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            //当天未签
                            if (item.isOut == 0 && sign.canDoSign.value)
                              GestureDetector(
                                onTap: () async {
                                  if (user.userModel.value?.idAuthStatus == 0) {
                                    authDialog();
                                  } else {
                                    sign.finishSign();
                                  }
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 65.h,
                                      width: 44.w,
                                      decoration: BoxDecoration(
                                        color: const Color(0xff1576FF),
                                        borderRadius: BorderRadius.circular(22),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const CircleAvatar(
                                            radius: 12,
                                            backgroundImage: AssetImage(
                                                'assets/images/signed.png'),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'days'.trArgs(
                                                [(index + 1).toString()]),
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xffffffff)),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            // 当天之前
                            if (item.isOut == 1)
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 65.h,
                                    width: 44.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffF0F0F0),
                                      borderRadius: BorderRadius.circular(22.w),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const CircleAvatar(
                                          radius: 12,
                                          backgroundImage: AssetImage(
                                              'assets/images/sign.png'),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'days'
                                              .trArgs([(index + 1).toString()]),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xff7F828A),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            // 当天之后
                            if (item.isOut == 2)
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 65.h,
                                    width: 44.w,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffF0F0F0),
                                      borderRadius: BorderRadius.circular(22.w),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CircleAvatar(
                                          radius: 12,
                                          backgroundColor: Colors.white,
                                          child: Text(
                                            '+${item.bt}',
                                            style: const TextStyle(
                                              color: Color(0xff7F828A),
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'days'
                                              .trArgs([(index + 1).toString()]),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xff7F828A),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        item.isOut == 0
                            ? Text(
                                sign.canDoSign.value
                                    ? 'today'.tr
                                    : 'signedIn'.tr,
                                style: const TextStyle(
                                    fontSize: 12, color: Color(0xff1576FF)),
                              )
                            : Text(
                                item.date.substring(5, 10),
                                style: const TextStyle(
                                    fontSize: 12, color: Color(0xff828185)),
                              ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SingInList extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final sign = Get.find<BtTaskLogic>();
  SingInList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: sign.taskList.length,
        itemBuilder: (context, index) {
          final item = sign.taskList[index];
          return ListTile(
            contentPadding: EdgeInsets.fromLTRB(0, 12.h, 0, 0),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(item.icon, width: 48),
            ),
            title: Row(
              children: [
                Flexible(
                  child: Text(
                    item.title,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xffffe9c6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset('assets/images/icons/BTB.png',
                          width: 12, fit: BoxFit.cover),
                      SizedBox(width: 2.w),
                      Text(
                        '${item.num}',
                        style:
                            TextStyle(fontSize: 10, color: Color(0xfff4891c)),
                      ),
                      Text(
                        'btb'.tr,
                        style:
                            TextStyle(fontSize: 10, color: Color(0xfff4891c)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            subtitle: Text(item.desc, style: const TextStyle(fontSize: 12)),
            trailing: SizedBox(
              width: 60.w,
              height: 24.h,
              child: AuthButton(
                fontSize: 12,
                borderRadius: 12.h,
                read: item.canDo == 1,
                text: item.canDo == 1 ? item.buttonText : 'completed'.tr,
                onPressed: () async {
                  if (item.canDo == 1) {
                    final result = await Navigator.pushNamed(context, item.url);
                    if (result == null) {
                      await sign.getTask();
                      await user.getGrade();
                    }
                  }
                },
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          );
        },
      ),
    );
  }
}
