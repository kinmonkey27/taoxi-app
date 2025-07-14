import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/routes/app_pages.dart';
import '../products_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MarketPage extends StatelessWidget {
  final products = Get.find<ProductsLogic>();
  MarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/invite_bg.png'),
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Column(
        children: [
          AppBar(
            title: Text('算力包'),
          ),
          Expanded(
            child: Obx(
              () => EasyRefresh(
                onRefresh: products.refreshData,
                onLoad: products.getList,
                child: ListView.builder(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  itemCount: products.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = products.data[index];
                    return Stack(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            products.uuid.value = item.uuid;
                            products.getDetail();
                            Get.toNamed(AppRoutes.marketDetailPage);
                          },
                          behavior: HitTestBehavior.translucent,
                          child: Container(
                            padding:
                                EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                            margin: EdgeInsets.only(bottom: 12.h),
                            decoration: BoxDecoration(
                              color: Color(0xffffffff),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Image.network(
                                      item.thumb,
                                      width: 72.w,
                                    ),
                                    SizedBox(width: 16.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(item.title),
                                          SizedBox(height: 12.w),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              settingsColumn(
                                                formatNumber(
                                                    item.totalFree.toString()),
                                                '总解锁',
                                              ),
                                              Spacer(),
                                              settingsColumn(
                                                '${item.freezeDays}天',
                                                '有效期',
                                              ),
                                              Spacer(),
                                              settingsColumn(
                                                item.freezeOrgLimit.toString(),
                                                '持有上限',
                                              ),
                                              Spacer(),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 12.w),
                                const DividerLine(padding: 0),
                                SizedBox(height: 12.w),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${double.parse(item.freezeNum).round()} BTB',
                                      style: TextStyle(
                                        color: Color(0xffFF2717),
                                        fontSize: 17,
                                      ),
                                    ),
                                    AuthButton(
                                      height: 28,
                                      fontSize: 12,
                                      borderRadius: 4,
                                      padding: 10,
                                      text: ''
                                          '立即授权',
                                      onPressed: () async {
                                        products.uuid.value = item.uuid;
                                        products.getDetail();
                                        Get.toNamed(AppRoutes.marketDetailPage);
                                      },
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xfffceedf),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                ),
                              ),
                              padding: EdgeInsets.fromLTRB(10, 2, 10, 2),
                              child: Text(
                                '已持有：${item.haveNum}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xffFF8718),
                                ),
                              ),
                            ))
                      ],
                    );
                  },
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget settingsColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Color(0xff333333),
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Color(0xff999999), fontSize: 11),
        ),
      ],
    );
  }
}
