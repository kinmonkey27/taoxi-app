import 'package:boss_im/pages/mine/order/order_logic.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/keep_alive.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderPage extends StatelessWidget {
  final logic = Get.find<OrderLogic>();
  OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/page_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text('订单列表'.tr),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(46.h),
            child: Container(
              padding: EdgeInsets.only(bottom: 8.h),
              child: TabBar(
                splashFactory: NoSplash.splashFactory,
                dividerHeight: 0,
                indicatorColor: Colors.transparent,
                labelStyle:
                    TextStyle(fontSize: 15.w, fontWeight: FontWeight.w600),
                unselectedLabelStyle: TextStyle(fontSize: 15.w),
                labelColor: const Color(0xff333333),
                onTap: (index) {
                  final tabLogic = logic.tabLogics[index];
                  tabLogic.onRefresh();
                  // if (tabLogic.list.isEmpty) {
                  //   tabLogic.onRefresh();
                  // }
                },
                tabs: logic.tabList.map((item) {
                  return Tab(text: item['name']);
                }).toList(),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: List.generate(logic.tabList.length, (index) {
            final tabLogic = logic.tabLogics[index];
            return Obx(() {
              final list = tabLogic.list;
              return RefreshList(
                controller: tabLogic.refreshController,
                onRefresh: tabLogic.onRefresh,
                onLoading: tabLogic.onLoading,
                isEmpty: list.isEmpty,
                child: ListView.separated(
                  padding: EdgeInsets.only(top: 10.w),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, i) {
                    return orderItem(list[i]);
                  },
                ),
              );
            });
          }),
        ),
      ),
    );
  }

  Widget orderItem(item) {
    return InkWell(
      onTap: () => logic.getDetail(item.uuid),
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.all(15.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Text(
                  item.time ?? '',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  logic.statusList[item.status],
                  style: TextStyle(
                    fontSize: 15.w,
                    color: item.status == 1 ? Colors.orange : Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 22.h),
            SizedBox(
              height: 86.h,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      item.good.goodThumb,
                      width: 86.w,
                      height: 86.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.good.goodName,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('¥${item.price}'),
                              const Spacer(),
                              Text(
                                'x ${item.num}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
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
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '应付总额 ¥',
                  style: TextStyle(
                    fontSize: 13.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${item.total}',
                  style: TextStyle(
                    fontSize: 20.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            if (item.status == 2) SizedBox(height: 13.h),
            if (item.status == 2) DividerLine(padding: 0),
            if (item.status == 2) SizedBox(height: 10.h),
            if (item.status == 2)
              SizedBox(
                width: 100.w,
                child: ConfirmButton(
                  text: '确认收货',
                  isPadding: false,
                  padding: 5.h,
                  onPressed: () => logic.confirm(item.uuid),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
