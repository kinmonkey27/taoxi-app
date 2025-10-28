import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/mine/member/member_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MemberPage extends StatelessWidget {
  final logic = Get.find<MemberLogic>();
  MemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = logic.gradeInfo();
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            '会员中心'.tr,
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            Icon(
              Icons.lightbulb_outline_rounded,
              size: 14.w,
            ),
            Text(
              '规则',
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(width: 16.w),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/member_${logic.grade}_bg.png'),
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: ListView(
              children: [
                Container(
                  height: 205.h,
                  padding: EdgeInsets.symmetric(horizontal: 44.w),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/member_${logic.grade}.png'),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 126.h),
                      Text(
                        '月度新增成长值：584/1000',
                        style:
                            TextStyle(fontSize: 11.w, color: info['Color_01']),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 4.h),
                        width: 268.w,
                        height: 5.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2.5.r),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: 100.w,
                              height: 5.h,
                              decoration: BoxDecoration(
                                color: info['Color_01'],
                                borderRadius: BorderRadius.circular(2.5.r),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 268.w,
                        child: Row(
                          children: [
                            Text(
                              'V1',
                              style: TextStyle(
                                fontSize: 11.w,
                                color: info['Color_01'],
                              ),
                            ),
                            Spacer(),
                            Text(
                              'V2',
                              style: TextStyle(
                                fontSize: 11.w,
                                color: info['Color_01'],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Image.asset(
                      'assets/images/member_${logic.grade}_banner.png',
                      height: 15.h,
                    )
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'V1初享家',
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                    Text(
                      'V2悦享家',
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                    Text(
                      'V3超享家',
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                    Text(
                      'V4尊享家',
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                    Text(
                      'V5创想家',
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Container(
                  height: 150.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.w, vertical: 25.h),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          'assets/images/member_${logic.grade}_mask.png'),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '距离V2悦享家还差3923月度新增成长值',
                        style: TextStyle(
                          fontSize: 15.w,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '近30天完成以下目标，可升至悦享家',
                        style: TextStyle(
                          fontSize: 13.w,
                          color: Colors.white70,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        width: 280.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0x80999999),
                              Color(0x005F7FB9),
                            ],
                          ),
                        ),
                        child: Text(
                          '当前推广数据统计至2025.09.30',
                          style: TextStyle(
                            fontSize: 12.w,
                            color: Colors.white60,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: Offset(0, -32.h),
                  child: Container(
                    padding: EdgeInsets.all(15.w),
                    decoration: BoxDecoration(
                      color: Color(0xffF3F4FB),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(25.r),
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  SizedBox(width: 15.w),
                                  Text(
                                    '团队月度数据'.tr,
                                    style: TextStyle(
                                      fontSize: 16.w,
                                      color: info['Color_02'],
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                              Row(
                                children: [
                                  dataGrid('1313', '直邀人数(人)'.tr),
                                  dataGrid('40%', '间邀人数(人)'.tr),
                                  dataGrid('40%', '直邀消费额(元)'.tr),
                                  dataGrid('40%', '间推奖励(元)'.tr),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  SizedBox(width: 15.w),
                                  Text(
                                    'V1初想家会员权益'.tr,
                                    style: TextStyle(
                                      fontSize: 16.w,
                                      color: info['Color_02'],
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 15.h),
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                margin: EdgeInsets.symmetric(horizontal: 15.w),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(12.r),
                                  ),
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Color(0xff7599DC).withOpacity(.3),
                                      Color(0x007599DC),
                                    ],
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    dataGrid('40%', '自购奖励'.tr),
                                    dataGrid('40%', '直推奖励'.tr),
                                    dataGrid('40%', '间推奖励'.tr),
                                  ],
                                ),
                              ),
                              serveGrid(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget dataGrid(String value, String title) {
    final info = logic.gradeInfo();
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 15.w,
              fontWeight: FontWeight.w700,
              color: info['Color_02'],
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 11.w,
              color: info['Color_02'],
            ),
          ),
        ],
      ),
    );
  }

  Widget serveGrid() {
    final info = logic.gradeInfo();
    return GridView.count(
      childAspectRatio: 1.1,
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: logic.serveList.map((item) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/${item['icon']}.png', width: 50.w),
            Text(
              item['name']!,
              style: TextStyle(
                fontSize: 12.w,
                color: info['Color_02'],
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
