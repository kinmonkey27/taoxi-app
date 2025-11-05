import 'package:boss_im/pages/mine/order/order_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:boss_im/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrderDetailPage extends StatelessWidget {
  OrderDetailPage({super.key});
  final logic = Get.find<OrderLogic>();
  late final model = logic.orderModel.value!;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(logic.statusList[model.status])),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/team_bg.png'),
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(10.w),
            children: [
              address(),
              SizedBox(height: 10.h),
              goods(),
              SizedBox(height: 10.h),
              order(),
              SizedBox(height: 10.h),
              rights(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: model.status == 2
          ? ConfirmButton(
              text: '确认收货',
              onPressed: () {
                logic.confirm(model.uuid);
                Get.back();
              },
            )
          : SizedBox(),
    );
  }

  Widget address() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/icons/location.png',
                width: 16.w,
              ),
              SizedBox(width: 12.w),
              Text(
                model.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.w,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                model.mobile,
                style: TextStyle(fontSize: 14.w),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Container(
            padding: EdgeInsets.only(left: 28.w),
            child: Text(
              model.address,
              style: TextStyle(color: Colors.grey),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget goods() {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 68.h,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    model.good.goodThumb,
                    width: 68.w,
                    height: 68.h,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        model.good.goodName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: TextStyle(fontSize: 15.w),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text('¥${model.price}'),
                          const Spacer(),
                          Text(
                            'x ${model.num}',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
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
                style: TextStyle(fontSize: 13.w, fontWeight: FontWeight.w600),
              ),
              Text(
                '${model.total}',
                style: TextStyle(fontSize: 20.w, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget order() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('订单编号：'.tr),
              Spacer(),
              Text('${model.uuid}'),
              SizedBox(width: 4.w),
              copyText('${model.uuid}'),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Text('创建时间：'.tr),
              Spacer(),
              Text('${model.createdAt}'),
            ],
          ),
          if (model.expressUuid != 0) SizedBox(height: 12.h),
          if (model.expressUuid != 0)
            Row(
              children: [
                Text('配送方式：'.tr),
                Spacer(),
                Text('物流配送-${model.expressTitle}'),
              ],
            ),
          if (model.expressUuid != 0) SizedBox(height: 12.h),
          if (model.expressUuid != 0)
            Row(
              children: [
                Text('物流单号：'.tr),
                Spacer(),
                Text('${model.expressSn}'),
                SizedBox(width: 4.w),
                copyText('${model.expressSn}'),
              ],
            ),
        ],
      ),
    );
  }

  Widget rights() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('商品金额：'.tr),
              Spacer(),
              Text('¥${model.total}'),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Text('奖励喜豆：'.tr),
              Spacer(),
              Text('${model.pointNum}喜豆'),
            ],
          ),
        ],
      ),
    );
  }

  Widget copyText(text) {
    return GestureDetector(
      onTap: () => copy(text),
      child: Image.asset('assets/images/icons/copy.png', width: 28.w),
    );
  }
}
