import 'package:boss_im/components/null_page.dart';
import 'package:boss_im/enum/data.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/BTB/points_logic.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PointsRecordPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final points = Get.find<PointsLogic>();
  PointsRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: user.index.value,
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xffffffff),
          title: Text('余额变动明细'),
          bottom: TabBar(
            splashFactory: NoSplash.splashFactory,
            indicatorColor: Color(0xff3F6DE9),
            labelStyle: TextStyle(
                fontSize: 16.w,
                fontWeight: FontWeight.w600,
                color: Color(0xff333333)),
            unselectedLabelStyle:
                TextStyle(fontSize: 16.w, color: Color(0xff999999)),
            dividerHeight: 0,
            tabs: const <Widget>[
              Tab(text: '全部'),
              Tab(text: '支出'),
              Tab(text: '收入'),
              Tab(text: '冻结'),
              Tab(text: '解冻'),
            ],
            onTap: (int index) async {
              if (index == 0) points.type.value = 'all';
              if (index == 1) points.type.value = 'out';
              if (index == 2) points.type.value = 'in';
              if (index == 3) points.type.value = 'freeze';
              if (index == 4) points.type.value = 'free';
              await points.refreshData();
            },
          ),
        ),
        body: Obx(
          () => points.list.isEmpty
              ? const NullPage()
              : Container(
                  margin: EdgeInsets.only(top: 10.h),
                  color: Color(0xffffffff),
                  child: EasyRefresh(
                    onRefresh: points.refreshData,
                    onLoad: points.getList,
                    child: ListView.builder(
                      itemExtent: 64,
                      itemCount: points.list.length,
                      itemBuilder: (context, index) {
                        final item = points.list[index];
                        return ListTile(
                          title: Row(
                            children: [
                              Text(
                                PointsTypeEnum.getLabel(item.changeType),
                                style: TextStyle(fontSize: 14.w),
                              ),
                              if (item.changeType == 'aliveOutDo')
                                Tooltip(
                                  message:
                                      '转出申请提交后，当天晚上0点起转出积分将恢复为可用状态，您的贡献值将同步更新',
                                  child: Icon(
                                    Icons.info,
                                    color: Color(0xff000000),
                                    size: 15.w,
                                  ),
                                  padding: EdgeInsets.all(12.w),
                                  margin:
                                      EdgeInsets.symmetric(horizontal: 80.w),
                                  decoration: BoxDecoration(
                                    color: Color(0x99000000),
                                    borderRadius: BorderRadius.circular(6.w),
                                  ),
                                  triggerMode: TooltipTriggerMode.tap,
                                ),
                            ],
                          ),
                          subtitle: Text(
                            item.createdAt,
                            style: TextStyle(
                              fontSize: 12.w,
                              color: Color(0xff999999),
                            ),
                          ),
                          trailing: Text(
                            item.balanceChange,
                            style: TextStyle(fontSize: 16.w),
                          ),
                        );
                      },
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
