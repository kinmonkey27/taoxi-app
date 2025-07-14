import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/BTB/module/points_bao/points_bao_logic.dart';
import 'package:boss_im/pages/BTB/module/points_trade/points_trade_logic.dart';
import 'package:boss_im/pages/work/module/products/products_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showPayDialog() {
  Get.dialog(
    Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBar(
            leading: CloseButton(
              onPressed: () {
                Get.back();
                ToastTitle.showToast('取消支付');
              },
            ),
            title: const Text('请输入安全密码'),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: PinCodeExample(),
          ),
        ],
      ),
    ),
    barrierDismissible: false,
  );
}

final user = Get.find<UserLogic>();
final trade = Get.find<PointsTradeLogic>();
final alive = Get.find<PointsBaoLogic>();
final products = Get.find<ProductsLogic>();

class PinCodeExample extends StatefulWidget {
  const PinCodeExample({super.key});

  @override
  PinCodeExampleState createState() => PinCodeExampleState();
}

class PinCodeExampleState extends State<PinCodeExample> {
  TextEditingController textEditingController = TextEditingController();
  late FocusNode focusNode;
  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    textEditingController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: 6,
      obscureText: true,
      obscuringCharacter: '*',
      blinkWhenObscuring: true,
      animationType: AnimationType.scale,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(4),
        fieldHeight: 36.w,
        fieldWidth: 36.h,
        activeColor: const Color(0xffcccccc),
        inactiveColor: const Color(0x60cccccc),
        selectedColor: const Color(0xff3F6DE9),
        activeFillColor: Colors.white,
        selectedFillColor: Colors.white,
        inactiveFillColor: Colors.white,
      ),
      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
      cursorColor: Colors.black,
      animationDuration: const Duration(milliseconds: 300),
      enableActiveFill: true,
      controller: textEditingController,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      autoDisposeControllers: false,
      onCompleted: (v) {
        try {
          if (user.payType.value == 0) trade.transfer(v);
          if (user.payType.value == 1) alive.getAliveTrade(v);
          if (user.payType.value == 2) products.createProduct(v);
          Navigator.pop(context);
        } catch (e) {
          print(e);
        }
      },
      beforeTextPaste: (text) {
        return true;
      },
    );
  }
}
