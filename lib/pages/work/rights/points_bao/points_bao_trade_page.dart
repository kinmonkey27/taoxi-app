import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/pay.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/rights/points_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'points_bao_logic.dart';
import 'package:intl/intl.dart';

class PointsBaoTradePage extends StatefulWidget {
  const PointsBaoTradePage({super.key});

  @override
  State<PointsBaoTradePage> createState() => _PointsBaoTradePageState();
}

class _PointsBaoTradePageState extends State<PointsBaoTradePage> {
  final alive = Get.find<PointsBaoLogic>();
  final user = Get.find<UserLogic>();

  String getDay() {
    return DateFormat('MM-dd').format(DateTime.now().add(Duration(days: 2)));
  }

  @override
  void initState() {
    alive.amount.value.text = '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Obx(
        () => Scaffold(
          appBar: AppBar(
            title: Text(alive.type.value == 0 ? '转出' : '存入'),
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
                      '${alive.type.value == 0 ? '转出' : '存入'}数值',
                      style: TextStyle(
                          color: Color(0xff333333),
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 20.h),
                    Form(
                      key: alive.finishKey,
                      child: TextFormField(
                        controller: alive.amount.value,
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
                        // autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) return '数值不能为空';
                          if (alive.type.value == 0 &&
                              double.parse(value) >
                                  alive.aliveBalanceModel.value!.aliveNum) {
                            return '转出数量不能大于${alive.aliveBalanceModel.value!.aliveNum}';
                          }
                          if (alive.type.value == 1 &&
                              double.parse(value) >
                                  alive.aliveBalanceModel.value!.balance) {
                            return '转出数量不能大于${alive.aliveBalanceModel.value!.balance}';
                          }
                          return null;
                        },
                      ),
                    ),
                    const DividerLine(padding: 0),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        if (alive.type.value == 0)
                          Text(
                              '账户可转出：${alive.aliveBalanceModel.value?.aliveNum ?? 0} '),
                        if (alive.type.value == 1)
                          Text(
                              '账户可存入：${alive.aliveBalanceModel.value?.balance ?? 0} '),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            alive.amount.value.text = alive.type.value == 0
                                ? alive.aliveBalanceModel.value!.aliveNum
                                    .toString()
                                : alive.aliveBalanceModel.value!.balance
                                    .toString();
                          },
                          child: Text(
                            '全部',
                            style: TextStyle(
                                color: Color(0xff2455FF),
                                fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.w),
              Row(
                children: [
                  SizedBox(width: 10.w),
                  Icon(
                    Icons.error_outline_rounded,
                    size: 16.w,
                    color: Color(0x92333333),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    alive.type.value == 0
                        ? '转出部分将不再发放收益'
                        : '预计开始发放权益时间为${getDay()}',
                    style: TextStyle(color: Color(0xff1E242E), fontSize: 12.w),
                  ),
                ],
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
                text: alive.type.value == 0 ? '转出' : '存入',
                onPressed: () {
                  if (alive.finishKey.currentState!.validate()) {
                    user.payType.value = 1;
                    showPayDialog();
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
