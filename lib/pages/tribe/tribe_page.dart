import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/image_view.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'tribe_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TribePage extends StatefulWidget {
  const TribePage({super.key});

  @override
  TribePageState createState() => TribePageState();
}

class TribePageState extends State<TribePage> {
  final logic = Get.find<TribeLogic>();
  final user = Get.find<UserLogic>();

  Future<void> dialog(id) async {
    logic.uuid.value = id;
    await Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '确认删除此条内容吗？',
              style: TextStyle(
                color: Color(0xff333333),
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Get.back(),
                    child: Container(
                      alignment: Alignment.center,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: Color(0x101E242E),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        '取消',
                        style: TextStyle(
                          fontSize: 14.w,
                          color: Color(0xff1E242E),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: AuthButton(
                    height: 40.h,
                    fontSize: 14.w,
                    borderRadius: 6.r,
                    text: '删除',
                    onPressed: logic.del,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final list = logic.baseLogic.list;
        return Scaffold(
          appBar: AppBar(
            title: Text(logic.type.value == 0 ? '部落' : '我的部落'),
          ),
          body: Container(
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              color: Color(0xffffffff),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(15.r),
              ),
            ),
            child: RefreshList(
              controller: logic.baseLogic.refreshController,
              onRefresh: logic.baseLogic.onRefresh,
              onLoading: logic.baseLogic.onLoading,
              child: ListView.separated(
                itemCount: list.length,
                separatorBuilder: (context, index) => Divider(
                  height: 30.h,
                  thickness: .5.h,
                  color: Color(0xffEEEEEE),
                ),
                itemBuilder: (BuildContext context, int index) {
                  final item = list[index];
                  final isNewState = item.isZan == 0;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16.w),
                            child: Image.network(
                              item.avatar,
                              width: 32.w,
                              height: 32.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            item.nickname,
                            style: TextStyle(
                              fontSize: 15.w,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Spacer(),
                          if (item.isTop == 1)
                            AuthButton(
                              height: 24.h,
                              fontSize: 12.w,
                              padding: 12.w,
                              borderRadius: 6.r,
                              onPressed: () {},
                              text: '置顶',
                            )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.only(top: 8.h),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              item.desc,
                              style: TextStyle(fontSize: 14.w),
                            ),
                          ),
                          if (item.images.isNotEmpty)
                            GridView.count(
                              padding: EdgeInsets.symmetric(vertical: 8.h),
                              crossAxisCount: 3,
                              crossAxisSpacing: 10.w,
                              mainAxisSpacing: 10.h,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: item.images.map((i) {
                                final index = item.images.indexOf(i);

                                return InkWell(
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
                          if (item.images.isEmpty) SizedBox(height: 12.h),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            item.createdAt.toString(),
                            style: TextStyle(
                                fontSize: 11.w, color: Color(0xff999999)),
                          ),
                          const Spacer(),
                          if (item.isDel == 1)
                            InkWell(
                              onTap: () => dialog(item.uuid),
                              child: Row(
                                children: [
                                  Icon(Icons.delete, size: 16.w),
                                  Text(
                                    '删除',
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          SizedBox(width: 24.w),
                          InkWell(
                            onTap: () async {
                              await logic.like(item.uuid);
                              setState(() {
                                item.isZan = isNewState ? 1 : 0; // 切换状态
                                item.zanNum += isNewState ? 1 : -1;
                              });
                            },
                            child: Row(
                              children: [
                                isNewState
                                    ? Icon(
                                        Icons.favorite_border,
                                        size: 20.w,
                                      )
                                    : Icon(
                                        Icons.favorite,
                                        size: 20.w,
                                        color: Colors.red,
                                      ),
                                SizedBox(width: 4.w),
                                if (item.zanNum > 0)
                                  Text(
                                    item.zanNum.toString(),
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: 24.w),
                          InkWell(
                            onTap: () async {
                              logic.uuid.value = item.uuid;
                              await logic.commentLogic.onRefresh();
                              Get.bottomSheet(
                                Scaffold(
                                  backgroundColor: Colors.transparent,
                                  appBar: AppBar(
                                    automaticallyImplyLeading: false,
                                    title: Text('评论'),
                                  ),
                                  body: Obx(() {
                                    final list = logic.commentLogic.list;
                                    return RefreshList(
                                      controller:
                                          logic.commentLogic.refreshController,
                                      onLoading: logic.commentLogic.onLoading,
                                      child: ListView.separated(
                                        separatorBuilder: (context, index) =>
                                            SizedBox(height: 12.h),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w),
                                        itemCount: list.length,
                                        itemBuilder: (context, index) {
                                          final i = list[index];
                                          return Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Transform.translate(
                                                offset: Offset(0, 2.h),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.w),
                                                  child: Image.network(
                                                    i.avatar,
                                                    width: 32.w,
                                                    height: 32.h,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 8.w),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      i.nickname,
                                                      style: TextStyle(
                                                        fontSize: 12.w,
                                                        color:
                                                            Color(0x401E242E),
                                                      ),
                                                    ),
                                                    Text(
                                                      i.desc,
                                                      style: TextStyle(
                                                        fontSize: 14.w,
                                                        color:
                                                            Color(0xff1E242E),
                                                      ),
                                                    ),
                                                    SizedBox(height: 4.h),
                                                    Row(
                                                      children: [
                                                        Text(
                                                          i.createdAt,
                                                          style: TextStyle(
                                                            fontSize: 10.w,
                                                            color: Color(
                                                                0x401E242E),
                                                          ),
                                                        ),
                                                        Spacer(),
                                                        // if (i.isDel == 1)
                                                        //   GestureDetector(
                                                        //     onTap: () {
                                                        //       logic.uuid.value =
                                                        //           i.uuid;
                                                        //       logic.delComment();
                                                        //       setState(() =>
                                                        //           item.callNum--);
                                                        //     },
                                                        //     child: Text(
                                                        //       '删除',
                                                        //       style: TextStyle(
                                                        //         fontSize: 10.w,
                                                        //         color:
                                                        //             Color(0x401E242E),
                                                        //       ),
                                                        //     ),
                                                        //   ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    );
                                  }),
                                  bottomNavigationBar: Container(
                                    padding: EdgeInsets.fromLTRB(
                                        15.w, 15.w, 15.w, 0),
                                    decoration:
                                        BoxDecoration(color: Colors.white),
                                    child: SafeArea(
                                      child: TextField(
                                        controller: logic.descComment.value,
                                        maxLines: null,
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.grey[100],
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                            borderSide: BorderSide.none,
                                          ),
                                          suffixIcon: IconButton(
                                            onPressed: () async {
                                              await logic
                                                  .createComment(item.uuid);
                                              setState(() => item.callNum++);
                                            },
                                            icon: Icon(
                                              Icons.send,
                                              color: Color(0xff4691e4),
                                              size: 20.w,
                                            ),
                                          ),
                                          hintText: '添加评论',
                                          hintStyle: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12.w,
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 15.w),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24.r),
                                  ),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  size: 20.w,
                                ),
                                SizedBox(width: 4.w),
                                if (item.callNum > 0)
                                  Text(
                                    item.callNum.toString(),
                                    style: TextStyle(
                                      fontSize: 13.w,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          floatingActionButton: logic.type.value == 0
              ? GestureDetector(
                  onTap: () {
                    logic.getPrice();
                    Get.toNamed(AppRoutes.tribeCreatePage);
                  },
                  child: Image.asset(
                    'assets/images/icons/partner_release.png',
                    width: 48.w,
                  ),
                )
              : null,
        );
      },
    );
  }
}
