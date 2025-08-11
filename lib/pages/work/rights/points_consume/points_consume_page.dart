import 'dart:async';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/pay.dart';
import 'package:boss_im/pages/business/business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'points_consume_logic.dart';

class PointsConsumePage extends StatefulWidget {
  const PointsConsumePage({super.key});

  @override
  State<PointsConsumePage> createState() => _PointsBaoTradePageState();
}

class _PointsBaoTradePageState extends State<PointsConsumePage> {
  final logic = Get.find<PointsConsumeLogic>();
  Timer? _debounce;

  @override
  void initState() {
    logic.amount.value.text = '';
    logic.consume.value = '0';
    logic.amount.value.addListener(() {
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), logic.getRate);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Obx(
        () => Scaffold(
          appBar: AppBar(
            title: Text('兑换消费金'),
          ),
          body: ListView(
            padding: EdgeInsets.all(10.w),
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 17.h),
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '兑换数值',
                      style: TextStyle(
                          color: Color(0xff333333),
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 20.h),
                    Form(
                      key: logic.consumeKey,
                      child: TextFormField(
                        controller: logic.amount.value,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: '请输入',
                          hintStyle: TextStyle(
                              color: const Color(0x301E242E), fontSize: 14.w),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d{0,2}')),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) return '数值不能为空';
                          if (double.parse(value) >
                              logic.aliveBalanceModel.value!.aliveNum) {
                            return 'BTB可用余额不足';
                          }
                          return null;
                        },
                      ),
                    ),
                    const DividerLine(padding: 0),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        Text(
                            '账户兑换BTB：${logic.aliveBalanceModel.value?.balance ?? 0} '),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            logic.amount.value.text = logic
                                .aliveBalanceModel.value!.balance
                                .toString();
                          },
                          child: Text(
                            '全部',
                            style: TextStyle(
                              color: Color(0xff2455FF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 17.h),
                decoration: BoxDecoration(
                  color: Color(0xffffffff),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '可兑换消费金',
                      style: TextStyle(
                          color: Color(0xff333333),
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 20.h),
                    const DividerLine(padding: 0),
                    SizedBox(height: 14.h),
                    Text(
                      logic.consume.value,
                      style: TextStyle(
                          color: Color(0xff333333),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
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
                text: '确认兑换',
                onPressed: logic.changeBTB,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
