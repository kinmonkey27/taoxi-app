import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/pay.dart';
import 'package:boss_im/getX/user_logic.dart';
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
    return Obx(
      () => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title:
                Text(alive.type.value == 0 ? 'transferOut'.tr : 'deposit'.tr),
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
                      'transferAmount'.trArgs([
                        alive.type.value == 0 ? 'transferOut'.tr : 'deposit'.tr
                      ]),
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
                          hintText: 'input'.tr,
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
                          if (value == null || value.isEmpty) {
                            return 'valueCannotBeEmpty'.tr;
                          }
                          if (alive.type.value == 0 &&
                              double.parse(value) >
                                  alive.aliveBalanceModel.value!.aliveNum) {
                            return 'transferOutAmountExceedsAvailable'.trArgs([
                              alive.aliveBalanceModel.value!.aliveNum.toString()
                            ]);
                          }
                          if (alive.type.value == 1 &&
                              double.parse(value) >
                                  alive.aliveBalanceModel.value!.balance) {
                            return 'depositAmountExceedsAvailable'.trArgs([
                              alive.aliveBalanceModel.value!.balance.toString()
                            ]);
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
                            'accountTransferable'.trArgs([
                              alive.aliveBalanceModel.value?.aliveNum
                                      .toString() ??
                                  '0'
                            ]),
                          ),
                        if (alive.type.value == 1)
                          Text(
                            'accountDepositable'.trArgs([
                              alive.aliveBalanceModel.value?.balance
                                      .toString() ??
                                  '0'
                            ]),
                          ),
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
                            'all'.tr,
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
                        ? 'transferNoLongerEarnings'.tr
                        : 'estimatedBenefitsStart'.trArgs([getDay()]),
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
                text: alive.type.value == 0 ? 'transferOut'.tr : 'deposit'.tr,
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
