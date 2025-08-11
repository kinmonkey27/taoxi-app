import 'package:boss_im/components/list.dart';
import 'package:boss_im/components/null_page.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/enum/data.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

class PointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final points = Get.find<PointsLogic>();
  PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        initialIndex: user.index.value,
        length: 3,
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            title: const Text('我的权益'),
            bottom: TabBar(
              splashFactory: NoSplash.splashFactory,
              indicatorColor: Color(0xff3F6DE9),
              dividerHeight: 0,
              labelStyle: TextStyle(fontSize: 17.w),
              labelColor: const Color(0xff333333),
              unselectedLabelStyle: TextStyle(fontSize: 15.w),
              tabs: const <Widget>[
                Tab(text: 'BTB'),
                Tab(text: '消费金'),
                Tab(text: 'BTT'),
              ],
              onTap: (index) => user.index.value = index,
            ),
          ),
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/invite_bg.png'),
                alignment: Alignment.topCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                children: <Widget>[
                  VisibilityDetector(
                    key: const Key('Key'), // 固定 key
                    onVisibilityChanged: (info) {
                      if (info.visibleFraction > 0.5) {
                        user.getGrade();
                        points.btbLogic.onRefresh();
                      }
                    },
                    child: BTB(),
                  ),
                  VisibilityDetector(
                    key: const Key('consumeKey'), // 固定 key
                    onVisibilityChanged: (info) {
                      if (info.visibleFraction > 0.5) {
                        points.getBalance();
                        points.consumeLogic.onRefresh();
                      }
                    },
                    child: Consume(),
                  ),
                  VisibilityDetector(
                    key: const Key('BTTKey'), // 固定 key
                    onVisibilityChanged: (info) {
                      if (info.visibleFraction > 0.5) {
                        points.getBalance();
                        points.bttLogic.onRefresh();
                      }
                    },
                    child: BTT(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BTB extends StatelessWidget {
  BTB({super.key});

  final logic = Get.find<PointsLogic>();
  final user = Get.find<UserLogic>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return RefreshList(
          controller: logic.btbLogic.refreshController,
          onRefresh: logic.btbLogic.onRefresh,
          onLoading: logic.btbLogic.onLoading,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            children: [
              AspectRatio(
                aspectRatio: 345 / 278,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/rights_BTB.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BTB',
                            style: TextStyle(
                                color: Color(0xff1E242E).withOpacity(0.8),
                                fontSize: 13.w),
                          ),
                          Text(
                            user.infoModel.value?.valueOrg.total.toString() ??
                                '0',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 28.w,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff1E242E),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '待结算',
                                  style: TextStyle(
                                      color: Color(0xff1E242E).withOpacity(0.5),
                                      fontSize: 12.w),
                                ),
                                Text(
                                  formatNumber(
                                    user.infoModel.value?.valueOrg.freeze
                                            .toString() ??
                                        '0',
                                  ),
                                  style: TextStyle(
                                    color: Color(0xff1E242E),
                                    fontSize: 19.w,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(left: 20.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '可用',
                                    style: TextStyle(
                                        color:
                                            Color(0xff1E242E).withOpacity(0.5),
                                        fontSize: 12.w),
                                  ),
                                  Text(
                                    formatNumber(
                                      user.infoModel.value?.valueOrg.balance
                                              .toString() ??
                                          '0',
                                    ),
                                    style: TextStyle(
                                      color: Color(0xff1E242E),
                                      fontSize: 19.w,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 20.h),
                      AuthButton(
                        text: '兑换消费金',
                        onPressed: () =>
                            Get.toNamed(AppRoutes.pointsConsumePage),
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: pointsButton(
                              'assets/images/icons/BTB_trade.png',
                              '互转',
                              onTap: () {
                                if (user.userModel.value!.idAuthStatus == 0) {
                                  authDialog();
                                } else {
                                  Get.toNamed(AppRoutes.pointsTradePage);
                                }
                              },
                            ),
                          ),
                          Container(
                              width: .5, color: Color(0xffDFDFDF), height: 20),
                          Expanded(
                            child: pointsButton(
                              'assets/images/icons/BTB_code.png',
                              'BTB收取码',
                              onTap: () {
                                Get.toNamed(AppRoutes.pointsPaymentPage);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              GridView.count(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 168 / 69,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.productsPage),
                    child: Image.asset(
                      'assets/images/BTB_value.png',
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (user.userModel.value?.idAuthStatus == 0) {
                        authDialog();
                      } else {
                        Get.toNamed(AppRoutes.pointsRightsPage);
                      }
                    },
                    child: Image.asset(
                      'assets/images/BTB_grow.png',
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Obx(() {
                  final list = logic.btbLogic.list;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '余额变动记录',
                        style: TextStyle(
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff333333),
                        ),
                      ),
                      ListView.builder(
                        itemExtent: 64,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final item = list[index];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Row(
                              children: [
                                Text(
                                  PointsTypeEnum.getLabel(item.changeType),
                                  style: TextStyle(fontSize: 14.w),
                                ),
                                if (item.changeType == 'aliveOutDo')
                                  Tooltip(
                                    message:
                                        '转出申请提交后，当天晚上0点起转出积分将恢复为可用状态，您的贡献值将同步更新',
                                    child: Icon(
                                      Icons.info,
                                      color: Color(0xff000000),
                                      size: 15.w,
                                    ),
                                    padding: EdgeInsets.all(12.w),
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 80.w),
                                    decoration: BoxDecoration(
                                      color: Color(0x99000000),
                                      borderRadius: BorderRadius.circular(6.w),
                                    ),
                                    triggerMode: TooltipTriggerMode.tap,
                                  ),
                              ],
                            ),
                            subtitle: Text(
                              item.createdAt,
                              style: TextStyle(
                                fontSize: 12.w,
                                color: Color(0xff999999),
                              ),
                            ),
                            trailing: Text(
                              item.balanceChange,
                              style: TextStyle(fontSize: 16.w),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget pointsButton(String img, String title, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: SizedBox(
        height: 44.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(img, width: 20),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Color(0xff3F6DE9),
                fontSize: 15.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Consume extends StatelessWidget {
  Consume({super.key});
  final logic = Get.find<PointsLogic>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final shopNum = logic.aliveBalanceModel.value?.shopNum ?? 0;
        return ItemBuild(
          controller: logic.consumeLogic.refreshController,
          onRefresh: logic.consumeLogic.onRefresh,
          onLoading: logic.consumeLogic.onLoading,
          title: '消费金',
          aspectRatioHeight: 196,
          assetImagePath: 'assets/images/rights_consume.png',
          valueText: Text(
            shopNum.toString(),
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 28.w,
                fontWeight: FontWeight.w600,
                color: Color(0xff1E242E)),
          ),
        );
      },
    );
  }
}

class BTT extends StatelessWidget {
  final logic = Get.find<PointsLogic>();
  BTT({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bttNum = logic.aliveBalanceModel.value?.bttNum ?? 0;
      return ItemBuild(
        controller: logic.bttLogic.refreshController,
        onRefresh: logic.bttLogic.onRefresh,
        onLoading: logic.bttLogic.onLoading,
        title: 'BTT',
        aspectRatioHeight: 100,
        assetImagePath: 'assets/images/rights_BTT.png',
        valueText: Text(
          bttNum.toString(),
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              fontSize: 28.w,
              fontWeight: FontWeight.w600,
              color: Color(0xff1E242E)),
        ),
      );
    });
  }
}

class ItemBuild extends StatelessWidget {
  final String title;
  final double aspectRatioHeight;
  final String assetImagePath;
  final Widget valueText;
  final RefreshController controller;
  final VoidCallback onRefresh;
  final VoidCallback onLoading;

  ItemBuild({
    super.key,
    required this.title,
    required this.aspectRatioHeight,
    required this.assetImagePath,
    required this.valueText,
    required this.controller,
    required this.onRefresh,
    required this.onLoading,
  });
  final logic = Get.find<PointsLogic>();
  final user = Get.find<UserLogic>();

  @override
  Widget build(BuildContext context) {
    final list = user.index.value == 1
        ? logic.consumeLogic.list
        : user.index.value == 2
            ? logic.bttLogic.list
            : [];
    return RefreshList(
      controller: controller,
      onRefresh: onRefresh,
      onLoading: onLoading,
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        children: [
          AspectRatio(
            aspectRatio: 345 / aspectRatioHeight,
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(assetImagePath),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        color: Color(0xff1E242E).withOpacity(0.8),
                        fontSize: 13.w),
                  ),
                  valueText,
                  if (title == '消费金') ...[
                    Spacer(),
                    AuthButton(
                      text: '兑换BTT',
                      onPressed: () async {
                        await Get.toNamed(AppRoutes.pointsBTTPage);
                      },
                    ),
                    SizedBox(height: 12.h),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          if (title == 'BTT')
            Row(
              children: [
                Expanded(
                  child: AuthButton(
                      text: '互转',
                      onPressed: () async {
                        if (user.userModel.value!.idAuthStatus == 0) {
                          authDialog();
                        } else {
                          await Get.toNamed(AppRoutes.bttTradePage);
                        }
                      }),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: AuthButton(
                      text: 'BTT收取码',
                      onPressed: () {
                        Get.toNamed(AppRoutes.pointsPaymentPage);
                      }),
                ),
              ],
            ),
          if (title == 'BTT') SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
            decoration: BoxDecoration(
              color: Color(0xffffffff),
              borderRadius: BorderRadius.circular(8),
            ),
            child: VisibilityDetector(
              key: const Key('pointsKey'), // 固定 key
              onVisibilityChanged: (info) {
                // if (info.visibleFraction > 0.5) {
                //   logic.getBalance();
                //   logic.consumeLogic.onRefresh();
                //   logic.bttLogic.onRefresh();
                // }
              },
              child: Obx(() {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '余额变动记录',
                      style: TextStyle(
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff333333),
                      ),
                    ),
                    ListView.builder(
                      itemExtent: 64,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final item = list[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Row(
                            children: [
                              Text(
                                PointsTypeEnum.getLabel(item.changeType),
                                style: TextStyle(fontSize: 14.w),
                              ),
                              if (item.changeType == 'aliveOutDo')
                                Tooltip(
                                  message:
                                      '转出申请提交后，当天晚上0点起转出积分将恢复为可用状态，您的贡献值将同步更新',
                                  child: Icon(
                                    Icons.info,
                                    color: Color(0xff000000),
                                    size: 15.w,
                                  ),
                                  padding: EdgeInsets.all(12.w),
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 80.w),
                                  decoration: BoxDecoration(
                                    color: Color(0x99000000),
                                    borderRadius: BorderRadius.circular(6.w),
                                  ),
                                  triggerMode: TooltipTriggerMode.tap,
                                ),
                            ],
                          ),
                          subtitle: Text(
                            item.createdAt,
                            style: TextStyle(
                              fontSize: 12.w,
                              color: Color(0xff999999),
                            ),
                          ),
                          trailing: Text(
                            item.balanceChange,
                            style: TextStyle(fontSize: 16.w),
                          ),
                        );
                      },
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget pointsButton(String img, String title, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: SizedBox(
        height: 44.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(img, width: 20),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Color(0xff3F6DE9),
                fontSize: 15.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
