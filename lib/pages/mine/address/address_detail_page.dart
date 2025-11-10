import 'address_logic.dart';
import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddressDetailPage extends StatelessWidget {
  AddressDetailPage({super.key});

  final logic = Get.find<AddressLogic>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(title: Text(logic.title.value)),
        body: ListView(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  input(
                    '联系人',
                    'name',
                    logic.name.value,
                    logic.nameFocus.value,
                  ),
                  DividerLine(),
                  input(
                    '联系电话',
                    'phone',
                    logic.mobile.value,
                    logic.mobileFocus.value,
                  ),
                  DividerLine(),
                  input(
                    '详细地址',
                    'address',
                    logic.address.value,
                    logic.addressFocus.value,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Row(
                children: [
                  Text(
                    '是否设为默认地址',
                    style: TextStyle(fontSize: 15.w),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      logic.isCommon.value = 1 - logic.isCommon.value;
                      print(logic.isCommon.value);
                    },
                    child: Image.asset(
                      'assets/images/icons/address_${logic.isCommon.value == 1 ? 'true' : 'false'}.png',
                      width: 44.w,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: Material(
          elevation: 16,
          child: ConfirmButton(
            text: '保存',
            onPressed: logic.confirm,
            isEnabled: logic.name.value.text.isNotEmpty &&
                logic.mobile.value.text.isNotEmpty &&
                logic.address.value.text.isNotEmpty,
          ),
        ),
      ),
    );
  }

// 统一构建方法
  Widget input(String label, String hintText, TextEditingController controller,
      [FocusNode? focusNode]) {
    final hasText = controller.text.isNotEmpty;
    final focused = focusNode?.hasFocus ?? false;
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
        border: InputBorder.none,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        prefix: SizedBox(
          width: 80.w,
          child: Text(
            label.tr,
            style: TextStyle(fontSize: 15.w, color: Color(0xff333333)),
          ),
        ),
        hintText: hint(hintText.tr),
        hintStyle: TextStyle(color: Color(0xffcccccc)),
        suffixIcon: hasText && focused
            ? GestureDetector(
                onTap: () => controller.clear(),
                child: Icon(Icons.cancel, size: 18.w, color: Color(0xffd8d8d8)),
              )
            : null,
        contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 16.h),
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}
