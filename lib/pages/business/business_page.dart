import 'package:boss_im/components/list.dart';
import 'business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BusinessPage extends StatelessWidget {
  final logic = Get.find<BusinessLogic>();
  BusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/business_bg.png'),
            alignment: Alignment.topCenter,
          ),
        ),
        child: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 188.h - MediaQuery.of(context).padding.top,
                flexibleSpace: FlexibleSpaceBar(
                  background: InkWell(onTap: logic.getPledge),
                ),
              ),
            ];
          },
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
                child: ListView.separated(
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                  itemCount: list.length,
                  separatorBuilder: (context, index) => SizedBox(height: 15.h),
                  itemBuilder: (context, index) {
                    final item = list[index];
                    return InkWell(
                      onTap: () {
                        logic.id.value = item.uuid;
                        logic.getInfo();
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.network(
                              item.images[0],
                              width: 90.w,
                              height: 90.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: TextStyle(
                                    fontSize: 14.w,
                                    color: Color(0xff333333),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 17.h),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_rounded,
                                      color: Color(0xffdfdfdf),
                                      size: 16.w,
                                    ),
                                    SizedBox(width: 4.w),
                                    Expanded(
                                      child: Text(
                                        item.address,
                                        style: TextStyle(
                                          fontSize: 12.w,
                                          color: Color(0xff999999),
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 8.h),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0x50ffffff),
                                        Color(0x50CEE8FF),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(14.h),
                                  ),
                                  child: Row(
                                    children: [
                                      for (int i = 0; i < 5; i++)
                                        Icon(Icons.star_rounded,
                                            color: Color(0xffFFB300),
                                            size: 16.w),
                                      Text('5.0分',
                                          style: TextStyle(fontSize: 12.w)),
                                      Spacer(),
                                      Image.asset(
                                        'assets/images/business_shop.png',
                                        height: 28.h,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
