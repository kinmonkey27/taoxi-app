import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/components/authDialog.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/enum/data.dart';
import 'points_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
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
              onTap: (index) async {
                points.list.value = [];
                user.index.value = index;
                await points.getBalance();
                await points.refreshData();
              },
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
                  BTB(),
                  Consume(),
                  BTT(),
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
  final user = Get.find<UserLogic>();
  final points = Get.find<PointsLogic>();
  BTB({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
        key: const Key('Key'), // 固定 key
        onVisibilityChanged: (info) {
          if (info.visibleFraction > 0.5) {
            user.getGrade();
            points.refreshData();
          }
        },
        child: Obx(
          () => EasyRefresh(
            onRefresh: () {
              user.getGrade();
              points.refreshData();
            },
            onLoad: points.getList,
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
                                        color:
                                            Color(0xff1E242E).withOpacity(0.5),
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
                                          color: Color(0xff1E242E)
                                              .withOpacity(0.5),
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
                                width: .5,
                                color: Color(0xffDFDFDF),
                                height: 20),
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
                List(),
              ],
            ),
          ),
        ));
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
  final points = Get.find<PointsLogic>();

  Consume({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ItemBuild(
        title: '消费金',
        aspectRatioHeight: 120,
        assetImagePath: 'assets/images/rights_consume.png',
        valueText: points.aliveBalanceModel.value?.shopNum.toString() ?? '0',
        onRefresh: points.refreshData,
        onLoad: points.getList,
      ),
    );
  }
}

class BTT extends StatelessWidget {
  final points = Get.find<PointsLogic>();

  BTT({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ItemBuild(
        title: 'BTT',
        aspectRatioHeight: 98,
        assetImagePath: 'assets/images/rights_BTT.png',
        valueText: points.aliveBalanceModel.value?.bttNum.toString() ?? '0',
        onRefresh: points.refreshData,
        onLoad: points.getList,
      ),
    );
  }
}

class ItemBuild extends StatelessWidget {
  final String title;
  final double aspectRatioHeight;
  final String assetImagePath;
  final String? valueText;
  final VoidCallback onRefresh;
  final VoidCallback onLoad;

  const ItemBuild({
    super.key,
    required this.title,
    required this.aspectRatioHeight,
    required this.assetImagePath,
    this.valueText,
    required this.onRefresh,
    required this.onLoad,
  });

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      onRefresh: onRefresh,
      onLoad: onLoad,
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        children: [
          AspectRatio(
            aspectRatio: 345 / aspectRatioHeight,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                  SizedBox(height: 4.h),
                  Text(
                    valueText ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 28.w,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff1E242E)),
                  ),
                  if (title == '消费金') ...[
                    SizedBox(height: 4.h),
                    Text(
                      '消费金有效期3个月，请尽快消费',
                      style: TextStyle(
                          color: Color(0xff1E242E).withOpacity(0.5),
                          fontSize: 13.w),
                    ),
                  ],
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          List(), // 假设这里有一个名为List的组件
        ],
      ),
    );
  }
}

class List extends StatelessWidget {
  final points = Get.find<PointsLogic>();
  List({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return points.list.isNotEmpty
          ? Container(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Obx(
                () => Column(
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
                      itemCount: points.list.length,
                      itemBuilder: (context, index) {
                        final item = points.list[index];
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
                ),
              ),
            )
          : const SizedBox();
    });
  }
}
