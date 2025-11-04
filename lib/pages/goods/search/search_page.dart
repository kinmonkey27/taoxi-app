import 'package:boss_im/pages/goods/search/search_logic.dart';
import 'package:boss_im/widget/list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:boss_im/routes/app_pages.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});
  final logic = Get.find<SearchLogic>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: search(),
        actions: [SizedBox(width: 16.w)],
      ),
      body: RefreshList(
        controller: logic.baseLogic.refreshController,
        onRefresh: logic.baseLogic.onRefresh,
        onLoading: logic.baseLogic.onLoading,
        child: productList(),
      ),
    );
  }

  Widget search() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        children: [
          Image.asset('assets/images/icons/search.png', width: 16.w),
          Expanded(
            child: TextField(
              controller: logic.searchKey.value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                  borderSide: BorderSide.none,
                ),
                hintText: '请输入搜索内容',
                hintStyle: TextStyle(fontSize: 14.w, color: Colors.grey),
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              ),
            ),
          ),
          GestureDetector(
            onTap: logic.baseLogic.onRefresh,
            child: Container(
              padding: EdgeInsets.only(left: 12.w),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(width: .5.w, color: Color(0xffcccccc)),
                ),
              ),
              child: Text(
                '搜索',
                style: TextStyle(fontSize: 12.w, fontWeight: FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget productList() {
    return Obx(
      () {
        final list = logic.baseLogic.list;
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10.h,
            mainAxisSpacing: 10.w,
            childAspectRatio: 173 / 282,
          ),
          padding: EdgeInsets.all(10.w),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return InkWell(
              onTap: () => logic.getDetail(item.uuid),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                clipBehavior: Clip.hardEdge,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      item.goodThumb,
                      height: 172.h,
                      width: double.infinity,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        item.goodName,
                        style: TextStyle(fontWeight: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Spacer(),
                    Row(
                      children: [
                        SizedBox(width: 10.w),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xffFFEFEC),
                            borderRadius: BorderRadius.circular(2.r),
                            border: Border.all(
                              color: Color(0x40EE0000),
                              width: .5.w,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 3.w, vertical: 2.h),
                                decoration: BoxDecoration(
                                    color: Color(0xffFA2C18),
                                    borderRadius: BorderRadius.circular(2.r)),
                                child: Text(
                                  '奖励',
                                  style: TextStyle(
                                    fontSize: 9.w,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6.w),
                                child: Text(
                                  '${item.givePoint}喜豆',
                                  style: TextStyle(
                                    fontSize: 9.w,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xffFA2C18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 2.h),
                          child: Text(
                            '销量:${item.sellNum}',
                            style:
                                TextStyle(fontSize: 9.w, color: Colors.white),
                          ),
                        ),
                        SizedBox(width: 10.w),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        SizedBox(width: 10.w),
                        Text(
                          '¥',
                          style: TextStyle(
                            color: Color(0xffFA2C18),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${item.goodPrice}',
                          style: TextStyle(
                            fontSize: 20.w,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffFA2C18),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '¥${item.linePrice}',
                          style: TextStyle(
                            fontSize: 12.w,
                            color: Color(0xff9E9E9E),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
