import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:boss_im/routes/app_pages.dart';

class SearchResultPage extends StatelessWidget {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: search(),
        actions: [SizedBox(width: 16.w)],
      ),
      body: list(),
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
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                  borderSide: BorderSide.none, // 无边框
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
            onTap: () => Get.toNamed(AppRoutes.searchResultPage),
            child: Container(
              padding: EdgeInsets.only(left: 16.w),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                      width: 1.w, color: Colors.grey.withOpacity(.5)),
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

  Widget list() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xfff5f5f5).withOpacity(.8),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.h,
          mainAxisSpacing: 10.w,
          childAspectRatio: 173 / 282,
        ),
        padding: EdgeInsets.all(10.w),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 9,
        itemBuilder: (context, index) {
          // final item = list[index];
          return InkWell(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        'assets/images/points_banner.png',
                        width: 172.w,
                        height: 172.h,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        right: 8.w,
                        bottom: 8.h,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(.4),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 3.h),
                          child: Text(
                            '131131人参与',
                            style:
                                TextStyle(fontSize: 9.w, color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                    child: Text(
                      '意大利香橙夜销魂烤',
                      style: TextStyle(fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Spacer(),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: Color(0xffFFEFEC),
                      borderRadius: BorderRadius.circular(2.r),
                      border: Border.all(
                        color: Color(0x40EE0000),
                        width: .5.w, // 边框宽度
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
                            '17喜豆',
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline, // 基线对齐！
                    textBaseline: TextBaseline.alphabetic, // 必须要有，否则报错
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
                        '5699.0',
                        style: TextStyle(
                          fontSize: 20.w,
                          fontWeight: FontWeight.w500,
                          color: Color(0xffFA2C18),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '¥3999.0',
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
      ),
    );
  }
}
