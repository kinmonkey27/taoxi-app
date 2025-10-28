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
                  _buildInput(
                    '联系人',
                    'name',
                    logic.name.value,
                    logic.nameFocus.value,
                  ),
                  DividerLine(),
                  _buildInput(
                    '联系电话',
                    'phone',
                    logic.phone.value,
                    logic.phoneFocus.value,
                  ),
                  DividerLine(),
                  _buildInput(
                    '所在地区',
                    'address',
                    logic.address.value,
                    logic.addressFocus.value,
                  ),
                  DividerLine(),
                  _buildInput(
                    '详细地址',
                    'addressDetail',
                    logic.addressDetail.value,
                    logic.addressDetailFocus.value,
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
                    style: TextStyle(fontSize: 15.w, color: Color(0xff333333)),
                  ),
                  Spacer(),
                  Image.asset(
                    'assets/images/icons/address_true.png',
                    width: 44.w,
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: Material(
          elevation: 16,
          child: ConfirmButton(text: '保存', onPressed: () {}),
        ),
      ),
    );
  }

// 统一构建方法
  Widget _buildInput(
      String label, String hintText, TextEditingController controller,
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
          child: Text(label.tr, style: TextStyle(fontSize: 15.w)),
        ),
        hintText: hint(hintText.tr),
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
