import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/module/settings/module/pay_settings/pay_settings_logic.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PayPasswordPage extends StatelessWidget {
  PayPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text(
            'paymentPassword'.tr,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xff333333),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'enterPaymentPassword'.tr,
            style: TextStyle(fontSize: 14, color: Color(0xff999999)),
          ),
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 56.w, vertical: 40.h),
            child: const PinCodeExample(),
          ),
        ],
      ),
    );
  }
}

class PinCodeExample extends StatefulWidget {
  const PinCodeExample({super.key});

  @override
  PinCodeExampleState createState() => PinCodeExampleState();
}

class PinCodeExampleState extends State<PinCodeExample> {
  final user = Get.find<UserLogic>();
  final logic = Get.find<PaySettingsLogic>();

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
        shape: PinCodeFieldShape.underline,
        fieldWidth: 20,
        activeColor: Color(0xff2455FF), // 当前输入框的颜色
        inactiveColor: Color(0xffCCCCCC), // 非当前输入框的颜色
        selectedColor: Color(0xff2455FF), // 被选中（聚焦）输入框的颜色
        disabledColor: Colors.transparent,
        activeFillColor: Colors.transparent,
        inactiveFillColor: Colors.transparent,
        selectedFillColor: Colors.transparent,
      ),
      textStyle: const TextStyle(fontWeight: FontWeight.normal),
      cursorColor: Colors.black,
      animationDuration: const Duration(milliseconds: 300),
      enableActiveFill: true,
      keyboardType: TextInputType.number,
      focusNode: FocusNode(),
      onCompleted: (v) async => logic.updatePassword(v),
      onChanged: (value) => logic.password.value = value,
      beforeTextPaste: (text) {
        return true;
      },
    );
  }
}
