import 'package:boss_im/routes/app_pages.dart';

import '../business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:boss_im/components/button.dart';

class BusinessDetailPage extends StatefulWidget {
  const BusinessDetailPage({super.key});

  @override
  State<BusinessDetailPage> createState() => _BusinessDetailPageState();
}

class _BusinessDetailPageState extends State<BusinessDetailPage> {
  final logic = Get.find<BusinessLogic>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 250.h,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Obx(
                () => Image.network(
                  logic.businessModel.value!.images[0],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            backgroundColor: Color(0xfff5f5f5), // 初始为透明
          ),
          SliverPadding(padding: EdgeInsets.only(top: 10.h)),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/business_detail.png'),
                        alignment: Alignment.topCenter,
                      ),
                    ),
                    padding: EdgeInsets.all(15.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          logic.businessModel.value!.title,
                          style: TextStyle(
                            fontSize: 17.w,
                            color: Color(0xff333333),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Text(
                              '营业时间',
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff666666),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 8.w),
                              width: .5.w,
                              height: 13.h,
                              color: Color(0xffE4E4E4),
                            ),
                            Text(
                              '周一至周日',
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff666666),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Text(
                              '联系电话',
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff666666),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 8.w),
                              width: .5.w,
                              height: 13.h,
                              color: Color(0xffE4E4E4),
                            ),
                            Text(
                              logic.businessModel.value!.mobile.toString(),
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff666666),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: Color(0xffdfdfdf),
                              size: 16.w,
                            ),
                            Text(
                              logic.businessModel.value!.address,
                              style: TextStyle(
                                fontSize: 13.w,
                                color: Color(0xff999999),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    padding: EdgeInsets.all(15.w),
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(10.r)),
                    ),
                    child: Text(logic.businessModel.value!.intro),
                  ),
                  Container(
                    color: Colors.white,
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Column(
                      children: logic.businessModel.value!.images
                          .sublist(1)
                          .map((url) => Image.network(url))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // SliverPadding(padding: EdgeInsets.only(top: 10.h)),
          // SliverToBoxAdapter(
          //   child: SingleChildScrollView(
          //     child: Container(
          //       decoration: BoxDecoration(
          //         image: DecorationImage(
          //           image: NetworkImage(
          //             logic.businessModel.value!.images[0],
          //           ),
          //           alignment: Alignment.topCenter,
          //         ),
          //       ),
          //       child: Column(
          //         children: [
          //           SizedBox(height: 208.h),
          //           Container(
          //             margin: EdgeInsets.symmetric(horizontal: 10.w),
          //             decoration: const BoxDecoration(
          //               image: DecorationImage(
          //                 image: AssetImage(
          //                     'assets/images/business_detail.png'),
          //                 alignment: Alignment.topCenter,
          //               ),
          //             ),
          //             padding: EdgeInsets.all(15.w),
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text(
          //                   logic.businessModel.value!.title,
          //                   style: TextStyle(
          //                     fontSize: 17.w,
          //                     color: Color(0xff333333),
          //                     fontWeight: FontWeight.w500,
          //                   ),
          //                 ),
          //                 SizedBox(height: 10.h),
          //                 Row(
          //                   children: [
          //                     Text(
          //                       '营业时间',
          //                       style: TextStyle(
          //                         fontSize: 13.w,
          //                         color: Color(0xff666666),
          //                       ),
          //                     ),
          //                     Container(
          //                       margin: EdgeInsets.symmetric(horizontal: 8.w),
          //                       width: .5.w,
          //                       height: 13.h,
          //                       color: Color(0xffE4E4E4),
          //                     ),
          //                     Text(
          //                       '周一至周日',
          //                       style: TextStyle(
          //                         fontSize: 13.w,
          //                         color: Color(0xff666666),
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //                 SizedBox(height: 4.h),
          //                 Row(
          //                   children: [
          //                     Text(
          //                       '联系电话',
          //                       style: TextStyle(
          //                         fontSize: 13.w,
          //                         color: Color(0xff666666),
          //                       ),
          //                     ),
          //                     Container(
          //                       margin: EdgeInsets.symmetric(horizontal: 8.w),
          //                       width: .5.w,
          //                       height: 13.h,
          //                       color: Color(0xffE4E4E4),
          //                     ),
          //                     Text(
          //                       logic.businessModel.value!.mobile.toString(),
          //                       style: TextStyle(
          //                         fontSize: 13.w,
          //                         color: Color(0xff666666),
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //                 SizedBox(height: 10.h),
          //                 Row(
          //                   children: [
          //                     Icon(
          //                       Icons.location_on_rounded,
          //                       color: Color(0xffdfdfdf),
          //                       size: 16.w,
          //                     ),
          //                     Text(
          //                       logic.businessModel.value!.address,
          //                       style: TextStyle(
          //                         fontSize: 13.w,
          //                         color: Color(0xff999999),
          //                       ),
          //                     ),
          //                   ],
          //                 ),
          //               ],
          //             ),
          //           ),
          //           SizedBox(height: 10.h),
          //           Container(
          //             width: double.infinity,
          //             margin: EdgeInsets.symmetric(horizontal: 10.w),
          //             padding: EdgeInsets.all(15.w),
          //             decoration: BoxDecoration(
          //               color: Color(0xffffffff),
          //               borderRadius:
          //                   BorderRadius.vertical(top: Radius.circular(10.r)),
          //             ),
          //             child: Text(logic.businessModel.value!.intro),
          //           ),
          //           Container(
          //             color: Colors.white,
          //             margin: EdgeInsets.symmetric(horizontal: 10.w),
          //             child: Column(
          //               children: logic.businessModel.value!.images
          //                   .sublist(1)
          //                   .map((url) => Image.network(url))
          //                   .toList(),
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 8.w, 16.w, 30.h),
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffDFDFDF),
              spreadRadius: .2.h,
            ),
          ],
        ),
        child: AuthButton(
          img: Image.asset(
            'assets/images/icons/business_pay.png',
            width: 18.w,
          ),
          borderRadius: 10.r,
          text: '付款',
          onPressed: () async {
            Get.toNamed(AppRoutes.businessAmountPage);
          },
        ),
      ),
    );
  }
}
