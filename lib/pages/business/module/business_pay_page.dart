import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/business/business_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:visibility_detector/visibility_detector.dart';

class BusinessPayPage extends StatelessWidget {
  final logic = Get.find<BusinessLogic>();
  final user = Get.find<UserLogic>();

  BusinessPayPage({super.key});
  formatNumber(number) {
    var formattedValue = number.toStringAsFixed(2);
    formattedValue = formattedValue.replaceAll(RegExp(r'(?<=\..*)0+$'), '');
    if (formattedValue.endsWith('.')) {
      formattedValue = formattedValue.substring(0, formattedValue.length - 1);
    }
    return formattedValue;
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('Key'), // 固定 key
      onVisibilityChanged: (info) async {
        if (info.visibleFraction > 0.5) {
          await logic.getBalance();
          await logic.getDiscount();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xfff3f3f3),
          title: Text('支付'),
        ),
        body: Obx(
          () => ListView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            children: [
              Column(
                children: [
                  SizedBox(height: 24.h),
                  Text(
                    '支付金额',
                    style: TextStyle(color: Color(0xff666666)),
                  ),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                          color: Color(0xff333333),
                          fontWeight: FontWeight.w600),
                      children: [
                        TextSpan(
                          text: '¥',
                          style: TextStyle(fontSize: 20.w),
                        ),
                        TextSpan(
                          text: formatNumber(logic.payAmount.value),
                          style: TextStyle(fontSize: 32.w),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: GestureDetector(
                  onTap: () {
                    user.index.value = 0;
                    Get.toNamed(AppRoutes.pointsConsumePage);
                  },
                  behavior: HitTestBehavior.translucent,
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Row(
                          children: [
                            SizedBox(width: 15.w),
                            Text('消费金抵扣'),
                            Spacer(),
                            Obx(
                              () => Text(
                                logic.consumeDifference.value > 0
                                    ? '消费金不足,还差${formatNumber(logic.consumeDifference.value)}个'
                                    : '${formatNumber(logic.consumeAmount.value)}个',
                                style: TextStyle(
                                    fontSize: 13.w, color: Color(0xff1E242E)),
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Image.asset(
                              'assets/images/icons/navigate.png',
                              width: 15.w,
                            ),
                            SizedBox(width: 15.w),
                          ],
                        ),
                      ),
                      if (logic.consumeDifference.value > 0)
                        Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                '您有${logic.aliveBalanceModel.value!.balance}个BTB可兑换为消费金，',
                                style: TextStyle(
                                    color: Color(0x501E242E), fontSize: 13.w),
                              ),
                              Text(
                                '立即兑换',
                                style: TextStyle(
                                    color: Color(0xff2455FF), fontSize: 13.w),
                              ),
                              SizedBox(width: 15.w),
                            ],
                          ),
                        ),
                      const DividerLine(),
                      ListTile(
                        title: Text(
                          '还需支付',
                          style: TextStyle(
                            fontSize: 13.w,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff1E242E),
                          ),
                          textAlign: TextAlign.end,
                        ),
                        trailing: Text(
                          '¥${formatNumber(logic.payDifference.value)}',
                          style: TextStyle(
                            fontSize: 18.w,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff1E242E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Text(
                '请选择付款方式',
                style: TextStyle(color: Color(0xff1E242E), fontSize: 12.w),
              ),
              SizedBox(height: 7.h),
              ListView.separated(
                separatorBuilder: (context, index) => const DividerLine(),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: logic.payList.length,
                itemBuilder: (context, index) {
                  final item = logic.payList[index];
                  return Obx(
                    () => ListTile(
                      tileColor: item['type'] != 'wechat'
                          ? Colors.white
                          : Colors.grey[200],
                      leading: Image.asset(item['icon']!, width: 24.w),
                      title: Text(item['title']!),
                      trailing: logic.payType.value == item['type']
                          ? Icon(Icons.check_circle,
                              color: Color(0xff3871f9), size: 17.w)
                          : Icon(Icons.circle_outlined,
                              color: Color(0xffcccccc), size: 17.w),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(index == 0 ? 10.r : 0),
                          bottom: Radius.circular(
                              index == logic.payList.length - 1 ? 10.r : 0),
                        ),
                      ),
                      onTap: () {
                        if (item['type'] != 'wechat') {
                          logic.payType.value = item['type']!;
                        }
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: Obx(
          () => Container(
            padding: EdgeInsets.fromLTRB(16.w, 12.w, 16.w, 30.h),
            decoration: BoxDecoration(
              color: Color(0xffffffff),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffDFDFDF),
                  spreadRadius: .2.h,
                ),
              ],
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          '待支付：',
                          style: TextStyle(
                            fontSize: 13.w,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff1E242E),
                          ),
                        ),
                        Text(
                          '¥${formatNumber(logic.payDifference.value)}',
                          style: TextStyle(
                            fontSize: 18.w,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffF44850),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '消费金抵扣：${formatNumber(logic.consumeAmount.value)}个',
                      style:
                          TextStyle(fontSize: 12.w, color: Color(0xff9E9E9E)),
                    ),
                  ],
                ),
                Spacer(),
                AuthButton(
                  padding: 20.w,
                  height: 36.h,
                  fontSize: 14.w,
                  borderRadius: 18.h,
                  text: '确认支付',
                  onPressed: logic.pay,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
