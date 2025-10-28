import 'package:boss_im/pages/mine/address/address_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddressPage extends StatelessWidget {
  AddressPage({super.key});
  final logic = Get.find<AddressLogic>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('收货地址')),
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(15.w, 16.h, 15.w, 12.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '大炮',
                      style: TextStyle(
                        fontSize: 16.w,
                        color: Color(0xff333333),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '1313141414',
                      style: TextStyle(
                        fontSize: 16.w,
                        color: Color(0xff333333),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 10.w),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'ddatadatadatadatadatadatadatadatadatadatadatadatadataata',
                        style: TextStyle(
                          color: Color(0xff666666),
                        ),
                      ),
                    ),
                    SizedBox(width: 44.w),
                  ],
                ),
                SizedBox(height: 10.h),
                DividerLine(padding: 0),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/icons/address_true.png',
                      width: 35.w,
                    ),
                    SizedBox(width: 6.w),
                    Text('已设为默认地址'),
                    Spacer(),
                    Image.asset(
                      'assets/images/icons/address_delete.png',
                      width: 16.w,
                    ),
                    SizedBox(width: 20.w),
                    GestureDetector(
                      child: Image.asset(
                        'assets/images/icons/address_edit.png',
                        width: 16.w,
                      ),
                      onTap: () => logic.goEdit('edit'),
                    ),
                    SizedBox(width: 10.w),
                  ],
                )
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: Material(
        elevation: 16,
        child: ConfirmButton(
          text: '新增收货地址',
          onPressed: () => logic.goEdit('add'),
        ),
      ),
    );
  }
}
