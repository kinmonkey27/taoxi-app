import 'package:boss_im/pages/boss/boss_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter/cupertino.dart';
import 'package:boss_im/components/list.dart'; // ✅ 导入 RefreshList

class BossPage extends StatelessWidget {
  BossPage({super.key});

  final logic = Get.put(BossLogic());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("公告")),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        clipBehavior: Clip.hardEdge,
        child: Obx(() {
          final list = logic.baseLogic.list;
          return RefreshList(
            controller: logic.baseLogic.refreshController,
            onRefresh: logic.baseLogic.onRefresh,
            onLoading: logic.baseLogic.onLoading,
            child: logic.isLoading.value && list.isEmpty
                ? _buildSkeletonList()
                : ListView.builder(
                    itemExtent: 64.h,
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Image.network(item.thumb!, width: 48.w),
                        ),
                        title: Container(
                          margin: EdgeInsets.only(bottom: 4.h),
                          child: Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff333333),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        subtitle: Text(
                          item.createdAt,
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xff999999)),
                        ),
                        trailing: item.isRead == 0
                            ? Badge.count(
                                backgroundColor: Color(0xffe94830),
                                count: 1,
                              )
                            : null,
                        onTap: () => logic.getDetail(item.uuid),
                      );
                    },
                  ),
          );
        }),
      ),
    );
  }

  Widget _buildSkeletonItem(BuildContext context, double height) {
    return Shimmer.fromColors(
      baseColor: Color(0xfff5f5f5),
      highlightColor: Color(0xfff5f5f5),
      child: ListTile(
        leading: Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6.r),
          ),
        ),
        title: Container(
          height: 16.h,
          width: double.infinity,
          color: Colors.white,
        ),
        subtitle: Container(
          height: 12.h,
          width: 100.w,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSkeletonList() {
    return ListView.builder(
      itemCount: 10, // 显示10个骨架项
      itemExtent: 64.h,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemBuilder: (context, index) {
        return _buildSkeletonItem(context, 64.h);
      },
    );
  }
}
