import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/rowTile.dart';
import 'package:boss_im/getX/download_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VersionPage extends StatelessWidget {
  final logic = Get.find<DownloadLogic>();
  VersionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('关于我们'),
      ),
      body: Obx(
        () => Column(
          children: [
            SizedBox(height: 64.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(16.w),
              child: Image.asset(
                'assets/images/logo.png',
                width: 100.w,
                height: 100.w,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'BOSS喜信',
              style: TextStyle(
                color: Color(0xff333333),
                fontSize: 17.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'V ${logic.version.value}',
              style: TextStyle(
                color: Color(0xff999999),
                fontSize: 14.w,
              ),
            ),
            SizedBox(height: 30.h),
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  RowTile(
                    title: '检查新版本',
                    subtitle:
                        logic.version.value == logic.versionModel.value!.version
                            ? 'V ${logic.version.value}'
                            : 'V ${logic.versionModel.value!.version}',
                    img: logic.version.value !=
                            logic.versionModel.value!.version
                        ? Container(
                            alignment: Alignment.center,
                            height: 12.h,
                            width: 24.h,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              'new',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 8.w),
                            ),
                          )
                        : SizedBox(),
                    onTap: () {
                      logic.getVersion();
                    },
                  ),
                  const DividerLine(),
                  const RowTile(
                    title: '备案号',
                    subtitle: '浙ICP备2025170021号-1',
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
