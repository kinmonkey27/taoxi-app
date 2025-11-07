import 'package:boss_im/pages/mine/address/address_logic.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/null_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddressPage extends StatelessWidget {
  AddressPage({super.key});

  final logic = Get.find<AddressLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('收货地址'.tr)),
      body: addressList(),
      bottomNavigationBar: Material(
        elevation: 16,
        child: ConfirmButton(
          text: '新增收货地址',
          onPressed: () => logic.goEdit(),
        ),
      ),
    );
  }

  Widget addressList() {
    return Obx(
      () => logic.list.isNotEmpty
          ? ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
              itemCount: logic.list.length,
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemBuilder: (BuildContext context, int index) {
                final item = logic.list[index];
                return InkWell(
                  onTap: () {
                    final arguments = Get.arguments;
                    final String? type = arguments?['type'];
                    print(type);
                    if (type == 'order') {
                      Get.back(result: item);
                    }
                  },
                  child: Container(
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
                              item.name,
                              style: TextStyle(
                                fontSize: 16.w,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            Text(
                              item.mobile,
                              style: TextStyle(
                                fontSize: 16.w,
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
                                item.address,
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                            SizedBox(width: 44.w),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        const DividerLine(padding: 0),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => logic.setCommon(item.uuid),
                              child: Image.asset(
                                'assets/images/icons/address_${item.isCommon == 1 ? 'true' : 'false'}.png',
                                width: 35.w,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text('已设为默认地址'.tr),
                            const Spacer(),
                            GestureDetector(
                              child: Image.asset(
                                'assets/images/icons/address_delete.png',
                                width: 16.w,
                              ),
                              onTap: () => logic.delete(item.uuid),
                            ),
                            SizedBox(width: 20.w),
                            GestureDetector(
                              child: Image.asset(
                                'assets/images/icons/address_edit.png',
                                width: 16.w,
                              ),
                              onTap: () => logic.goEdit(uuid: item.uuid),
                            ),
                            SizedBox(width: 10.w),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            )
          : NullPage(),
    );
  }
}
