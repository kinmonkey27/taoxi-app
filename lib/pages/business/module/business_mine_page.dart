import 'package:boss_im/components/divider.dart';
import 'package:boss_im/enum/data.dart';
import 'package:boss_im/routes/app_pages.dart';
import '../business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BusinessMinePage extends StatefulWidget {
  const BusinessMinePage({super.key});

  @override
  State<BusinessMinePage> createState() => _BusinessMinePageState();
}

class _BusinessMinePageState extends State<BusinessMinePage> {
  final logic = Get.find<BusinessLogic>();
  @override
  void initState() {
    logic.getMineList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('我的申请'),
      ),
      body: Obx(
        () => ListView.separated(
          itemCount: logic.mineList.length,
          separatorBuilder: (context, index) => const DividerLine(),
          itemBuilder: (context, index) {
            final item = logic.mineList[index];
            return GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.businessResultPage, arguments: {
                  'status': item.status,
                  'num': item.pledge,
                  'time': item.updatedAt,
                  'uuid': item.uuid,
                });
                logic.id.value = item.uuid;
              },
              behavior: HitTestBehavior.translucent,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(index == 0 ? 10.r : 0),
                    bottom: Radius.circular(
                        index == logic.mineList.length - 1 ? 10.r : 0),
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 18.h),
                child: Row(
                  children: [
                    Text(
                      item.title,
                      style: TextStyle(fontSize: 14.w),
                    ),
                    Spacer(),
                    Text(
                      BusinessEnum.getLabel(item.status),
                      style: TextStyle(
                        fontSize: 14.w,
                        color: BusinessEnum.getColor(item.status),
                      ),
                    ),
                    Image.asset(
                      'assets/images/icons/navigate.png',
                      width: 14.w,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
