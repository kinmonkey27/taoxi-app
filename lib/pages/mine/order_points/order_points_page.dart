import 'order_points_logic.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderPointsPage extends StatelessWidget {
  final logic = Get.find<OrderPointsLogic>();
  OrderPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('积分订单'.tr)),
      body: Obx(() {
        final list = logic.baseLogic.list;
        return RefreshList(
          controller: logic.baseLogic.refreshController,
          onRefresh: logic.baseLogic.onRefresh,
          onLoading: logic.baseLogic.onLoading,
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
      }),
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
                              Text('${item.price}'),
                              Image.asset(
                                'assets/images/icons/points.png',
                                width: 20.w,
                              ),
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
                  '应付总额 ',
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
                Image.asset(
                  'assets/images/icons/points.png',
                  width: 28.w,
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
