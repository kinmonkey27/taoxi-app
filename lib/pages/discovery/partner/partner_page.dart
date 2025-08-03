import 'package:boss_im/components/image_view.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/enum/data.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'partner_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PartnerPage extends StatefulWidget {
  const PartnerPage({super.key});

  @override
  PartnerPageState createState() => PartnerPageState();
}

class PartnerPageState extends State<PartnerPage> {
  final logic = Get.find<PartnerLogic>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          if (logic.circleType.value == 'self') {
            logic.circleType.value = '';
            logic.baseLogic.list.value = [];
            await logic.baseLogic.onRefresh();
          } else {
            Get.back();
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(logic.circleType.value == ''
                ? 'partnerCircle'.tr
                : 'myPost'.tr),
            actions: [
              if (logic.circleType.value == '')
                GestureDetector(
                  onTap: () async {
                    logic.circleType.value = 'self';
                    logic.baseLogic.onRefresh();
                  },
                  child: Container(
                    padding: EdgeInsets.only(right: 16),
                    child: Image.asset(
                      'assets/images/icons/partner_mine.png',
                      width: 20,
                    ),
                  ),
                )
            ],
          ),
          body: Obx(() {
            final list = logic.baseLogic.list;
            return RefreshList(
              controller: logic.baseLogic.refreshController,
              onRefresh: logic.baseLogic.onRefresh,
              onLoading: logic.baseLogic.onLoading,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                itemCount: list.length,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (BuildContext context, int index) {
                  final item = list[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16.w),
                              child: Image.network(
                                item.orgInfo.avatar,
                                width: 32.w,
                                height: 32.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      item.orgInfo.title,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (logic.circleType.value == 'self')
                                      auditStatus(item.status),
                                    if (item.status == 'PUBLISHED')
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4.r),
                                          color: Color(0xffF9E3B8),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 4.w, vertical: 2.h),
                                        margin: EdgeInsets.only(left: 8.w),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset(
                                                'assets/images/icons/BTB.png',
                                                width: 12,
                                                fit: BoxFit.cover),
                                            SizedBox(width: 2.w),
                                            Text(
                                              'rewardBtb'.trArgs(
                                                  [item.giveBt.toString()]),
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  color: Color(0xff7F4E20)),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                                Text(
                                  item.createdAt.toString(),
                                  style: TextStyle(
                                      fontSize: 12, color: Color(0xff999999)),
                                ),
                              ],
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () async {
                                await logic.like(item.uuid);
                                if (item.isLike == 0) {
                                  setState(() {
                                    item.isLike = 1; // 更新为已点赞状态
                                    item.likeNum += 1; // 点赞数量加 1
                                  });
                                } else {
                                  setState(() {
                                    item.isLike = 0; // 更新为未点赞状态
                                    item.likeNum -= 1; // 点赞数量减 1
                                  });
                                }
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    item.isLike == 0
                                        ? 'assets/images/icons/like_cancel.png'
                                        : 'assets/images/icons/like.png',
                                    width: 16,
                                  ),
                                  Text(
                                    item.likeNum.toString(),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.only(top: 8.h),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                item.moment,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                            GridView.count(
                              padding: EdgeInsets.only(top: 8.h),
                              crossAxisCount: 3,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: item.images.map((i) {
                                final index = item.images.indexOf(i);
                                return GestureDetector(
                                  onTap: () {
                                    Get.to(() => ImageView(
                                        list: item.images, index: index));
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6.r),
                                      border: Border.all(
                                          width: .5.w,
                                          color: Color(0xffeeeeee)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6.r),
                                      child: Image.network(
                                        i,
                                        width: 150.w,
                                        height: 150.h,
                                        fit: BoxFit.fitWidth,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            if (item.status == 'UNPUBLISHED')
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0x10F32423),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                margin: EdgeInsets.only(top: 8.h),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8.w, vertical: 8.h),
                                child: Row(
                                  children: [
                                    Text(
                                      'reasonForRejection'.tr,
                                      style: TextStyle(
                                          color: Color(0xffF93940),
                                          fontSize: 12),
                                    ),
                                    Text(
                                      item.mark,
                                      style: TextStyle(
                                          color: Color(0xff999999),
                                          fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }),
          floatingActionButton: logic.circleType.value == ''
              ? GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoutes.partnerCreatePage);
                  },
                  child: Image.asset(
                    'assets/images/icons/partner_release.png',
                    width: 48.w,
                  ),
                )
              : null,
        ),
      ),
    );
  }

  Widget auditStatus(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "DRAFT":
        bgColor = Color(0xffd8e1fc);
        textColor = Color(0xff4269f6);
        break;
      case "PUBLISHED":
        bgColor = Color(0xffd3efda);
        textColor = Color(0xff50b04c);
        break;
      case "UNPUBLISHED":
        bgColor = Color(0xffe7e7e7);
        textColor = Color(0xff888888);
        break;
      default:
        bgColor = Color(0xffd8e1fc);
        textColor = Color(0xff4269f6);
    }
    return Container(
      margin: EdgeInsets.only(left: 8),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: bgColor,
      ),
      child: Text(
        PartnerTypeEnum.getLabel(status).tr,
        style: TextStyle(fontSize: 10, color: textColor),
      ),
    );
  }
}
