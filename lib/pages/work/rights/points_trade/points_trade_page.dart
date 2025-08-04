import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/components/pay.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'points_trade_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class PointsTradePage extends StatefulWidget {
  const PointsTradePage({super.key});

  @override
  State<PointsTradePage> createState() => _PointsTradePageState();
}

class _PointsTradePageState extends State<PointsTradePage> {
  final user = Get.find<UserLogic>();
  final trade = Get.find<PointsTradeLogic>();
  Timer? _debounce;
  @override
  void initState() {
    trade.id.value.text = '';
    trade.amount.value.text = '';
    trade.premium.value = 0;
    trade.total.value = 0;
    trade.getInfo();
    trade.baseLogic.onRefresh();
    trade.id.value.addListener(() {
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), trade.getUser);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('transferBetween'.tr),
        ),
        body: Obx(
          () => Form(
            key: trade.finishKey,
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              children: [
                Obx(
                  () => Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      margin: EdgeInsets.only(bottom: 12.w),
                      decoration: BoxDecoration(
                        color: const Color(0xffffffff), // 设置背景颜色
                        borderRadius: BorderRadius.circular(10), // 设置圆角
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'receiveAddress'.tr,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                                Friend(),
                              ],
                            ),
                          ),
                          const Divider(
                            height: 0.4,
                            thickness: 0.4,
                            color: Color(0xffEEEEEE),
                          ),
                          TextFormField(
                            controller: trade.id.value,
                            decoration: InputDecoration(
                              border: InputBorder.none, // 去掉边框
                              hintText: 'enterBossId'.tr,
                              suffixIcon: IconButton(
                                onPressed: () async {
                                  final result =
                                      await Get.toNamed(AppRoutes.scan);
                                  if (result != null) {
                                    trade.id.value.text = result.toString();
                                  }
                                },
                                icon: Image.asset(
                                  'assets/images/icons/scan_code.png',
                                  width: 24.w,
                                  height: 24.h,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.number, // 设置为数字键盘
                            inputFormatters: [
                              FilteringTextInputFormatter
                                  .digitsOnly, // 确保只接受数字输入
                            ],
                            // autovalidateMode: AutovalidateMode.onUserInteraction,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'receiveAddressCannotBeEmpty'.tr;
                              }
                              return null;
                            },
                          ),
                          // if (trade.id.value.text.isNotEmpty)
                          Container(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: trade.avatar.value.isNotEmpty
                                ? Row(
                                    children: [
                                      ClipOval(
                                          child: Image.network(
                                        trade.avatar.value,
                                        width: 32.w,
                                        height: 32.h,
                                        fit: BoxFit.cover,
                                      )),
                                      SizedBox(width: 8.w),
                                      Text(
                                        trade.name.value,
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  )
                                : Text('userNotFound'.tr),
                          )
                        ],
                      )),
                ),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    margin: EdgeInsets.only(bottom: 12.w),
                    decoration: BoxDecoration(
                      color: const Color(0xffffffff), // 设置背景颜色
                      borderRadius: BorderRadius.circular(10), // 设置圆角
                    ),
                    child: Column(
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Text(
                            'amount'.tr,
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                        TextFormField(
                          controller: trade.amount.value,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'enterAmount'.tr,
                          ),
                          onChanged: (value) {
                            if (_debounce?.isActive ?? false)
                              _debounce!.cancel();
                            _debounce =
                                Timer(const Duration(milliseconds: 500), () {
                              if (value.isNotEmpty) {
                                trade.premium.value =
                                    trade.tradeModel.value!.rate *
                                        double.parse(value);
                                trade.total.value =
                                    trade.premium.value + double.parse(value);
                              } else {
                                trade.premium.value = 0;
                                trade.total.value = 0;
                              }
                            });
                          },
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,4}')),
                          ],
                          // autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'quantityCannotBeEmpty'.tr;
                            }
                            if (double.parse(value) <
                                trade.tradeModel.value!.minNumber) {
                              return 'quantityTooLow'.trArgs([
                                trade.tradeModel.value!.minNumber.toString()
                              ]);
                            }
                            if (double.parse(value) >
                                trade.tradeModel.value!.maxNumber) {
                              return 'quantityTooHigh'.trArgs([
                                trade.tradeModel.value!.maxNumber.toString()
                              ]);
                            }
                            if (double.parse(value) >
                                double.parse(
                                    user.infoModel.value?.valueOrg.balance ??
                                        '0')) {
                              return 'quantityExceedsBalance'.tr;
                            }
                            return null; // 返回 null 表示校验通过
                          },
                        ),
                        const Divider(
                          height: 0.4,
                          thickness: 0.4,
                          color: Color(0xffEEEEEE),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: Row(
                            children: [
                              Text('balance'.tr,
                                  style: TextStyle(fontSize: 16)),
                              Spacer(),
                              Obx(() => Text(
                                    user.infoModel.value?.valueOrg.balance
                                            .toString() ??
                                        '0.00',
                                    style: const TextStyle(fontSize: 16),
                                  )),
                              Text(
                                'btb'.tr,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  margin: EdgeInsets.only(bottom: 12.w),
                  decoration: BoxDecoration(
                    color: const Color(0xffffffff), // 设置背景颜色
                    borderRadius: BorderRadius.circular(10), // 设置圆角
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Text(
                              'fee'.tr,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                          Spacer(),
                          Text(
                            '${NumberFormat('0.######').format(trade.premium.value)}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            'btb'.tr,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      const Divider(
                        height: 0.4,
                        thickness: 0.4,
                        color: Color(0xffEEEEEE),
                      ),
                      Row(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Text(
                              'amountToPay'.tr,
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                          ),
                          Spacer(),
                          Text(
                            '${NumberFormat('0.######').format(trade.total.value)}',
                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            'btb'.tr,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Color(0xffffffff),
            boxShadow: [
              BoxShadow(
                color: Color(0xffDFDFDF),
                spreadRadius: .2,
              ),
            ],
          ),
          child: SafeArea(
            child: AuthButton(
              text: 'confirmPayment'.tr,
              onPressed: () {
                if (trade.finishKey.currentState!.validate()) {
                  if (user.userModel.value!.securePwdIsSeted == 0) {
                    paySettingsDialog();
                  } else {
                    user.payType.value = 0;
                    showPayDialog();
                  }
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}

class Friend extends StatelessWidget {
  final logic = Get.find<PointsTradeLogic>();
  Friend({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height / 2,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(16.r),
              ),
            ),
            clipBehavior: Clip.hardEdge,
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                title: Text('selectFriend'.tr),
                centerTitle: true,
                actions: [
                  CloseButton(onPressed: Get.back),
                ],
              ),
              body: Obx(() {
                final list = logic.baseLogic.list;
                return RefreshList(
                  controller: logic.baseLogic.refreshController,
                  onRefresh: logic.baseLogic.onRefresh,
                  onLoading: logic.baseLogic.onLoading,
                  child: ListView.builder(
                    itemExtent: 56,
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = list[index];
                      return ListTile(
                        leading: ClipOval(
                          child: Image.network(
                            item.avatar,
                            width: 32.w,
                            height: 32.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(item.title),
                        subtitle: Text(item.numberId.toString()),
                        trailing:
                            logic.id.value.text == item.numberId.toString()
                                ? const Icon(
                                    Icons.check,
                                    color: Color(0xff205DFF),
                                  )
                                : const SizedBox(),
                        onTap: () {
                          logic.id.value.text = item.numberId.toString();
                          Get.back(); // 关闭弹窗
                        },
                      );
                    },
                  ),
                );
              }),
            ),
          ),
        );
      },
      child: Row(
        children: [
          Text('selectFriend'.tr),
          Image.asset(
            'assets/images/icons/navigate.png',
            width: 12.w,
          ),
        ],
      ),
    );
  }
}
