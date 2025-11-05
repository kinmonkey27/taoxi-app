import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/widget/list.dart';
import 'goods_points_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class GoodsPointsPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<GoodsPointsLogic>();
  GoodsPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('喜豆商城'.tr),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/task_bg.png'),
          ),
        ),
        child: RefreshList(
          controller: logic.baseLogic.refreshController,
          onRefresh: logic.baseLogic.onRefresh,
          onLoading: logic.baseLogic.onLoading,
          child: ListView(
            children: [
              points(),
              list(),
            ],
          ),
        ),
      ),
    );
  }

  Widget points() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 44.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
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
                  user.userModel.value!.value.balance.toString(),
                  style: TextStyle(fontSize: 32.w, fontWeight: FontWeight.w500),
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
    );
  }

  Widget list() {
    return Obx(() {
      final list = logic.baseLogic.list;
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: Color(0xfff5f5f5).withOpacity(.8),
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.h,
            mainAxisSpacing: 10.w,
            childAspectRatio: 172 / 245,
          ),
          padding: EdgeInsets.fromLTRB(0, 4.h, 0, 4.h),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          itemBuilder: (context, index) {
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
                      width: 172.w,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        item.goodName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        SizedBox(width: 10.w),
                        Text(
                          '${item.goodPrice}',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.w,
                            fontWeight: FontWeight.w500,
                            letterSpacing: .1,
                          ),
                        ),
                        Image.asset(
                          'assets/images/icons/points.png',
                          width: 26.w,
                        ),
                        Spacer(),
                        Container(
                          alignment: Alignment.center,
                          width: 70.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: Color(0xffFFCD01),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Text(
                            '立即兑换',
                            style: TextStyle(
                                fontSize: 12.w, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(width: 10.w),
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
    });
  }
}
