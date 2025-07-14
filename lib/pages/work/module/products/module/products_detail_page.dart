import '../products_logic.dart';
import 'package:boss_im/utils/public.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsDetailPage extends StatelessWidget {
  const ProductsDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('产品详情'),
      ),
      body: Content(),
    );
  }
}

class Content extends StatelessWidget {
  final products = Get.put(ProductsLogic());

  Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        children: [
          BuildContainer(
            child: Column(
              children: [
                Row(
                  children: [
                    Image.network(
                      products.productsAuthDetailModel.value?.thumb ?? '',
                      width: 72.w,
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(products.productsAuthDetailModel.value!.title),
                          SizedBox(height: 12.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              settingsColumn(
                                formatNumber(products
                                    .productsAuthDetailModel.value!.totalNum
                                    .toString()),
                                '总解锁',
                              ),
                              Spacer(),
                              settingsColumn(
                                '${products.productsAuthDetailModel.value!.freezeDays}天',
                                '有效期',
                              ),
                              Spacer(),
                              settingsColumn(
                                formatNumber(products.productsAuthDetailModel
                                    .value!.freezeOrgLimit
                                    .toString()),
                                '持有上限',
                              ),
                              Spacer(),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          BuildContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '数据统计',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GridTile(
                      title: formatNumber(products
                          .productsAuthDetailModel.value!.addNum
                          .toString()),
                      subtitle: '已解锁BTB',
                    ),
                    GridTile(
                      title:
                          '${products.productsAuthDetailModel.value!.addDay}',
                      subtitle: '已解锁天数',
                    ),
                    GridTile(
                      title: formatNumber(products
                          .productsAuthDetailModel.value!.remainingNum
                          .toString()),
                      subtitle: '待解锁BTB',
                    ),
                    GridTile(
                      title: formatNumber(products
                          .productsAuthDetailModel.value!.remainingDay
                          .toString()),
                      subtitle: '剩余天数',
                    ),
                  ],
                ),
              ],
            ),
          ),
          BuildContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '解锁奖励',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 12.h),
                List(),
              ],
            ),
          ),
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
              fontSize: 14),
        ),
        Text(
          label,
          style: TextStyle(color: Color(0xff999999), fontSize: 11),
        ),
      ],
    );
  }
}

class List extends StatelessWidget {
  final products = Get.put(ProductsLogic());
  List({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Container(
                color: Color(0xffF2F2FA),
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                        child: Center(
                            child: Text(
                      '赠送时间',
                      style: TextStyle(color: Color(0xff666666)),
                    ))),
                    Expanded(
                        child: Center(
                            child: Text(
                      '赠送BT',
                      style: TextStyle(color: Color(0xff666666)),
                    ))),
                  ],
                ),
              ),
              SafeArea(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: products.infoData.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = products.infoData[index];
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      color: index % 2 == 0
                          ? Colors.transparent
                          : Color(0xffF2F2FA),
                      child: Row(
                        children: [
                          Expanded(
                              child: Center(
                                  child: Text(
                            item.createdAt.substring(0, 10),
                            style: TextStyle(color: Color(0xff666666)),
                          ))),
                          Expanded(
                              child: Center(
                                  child: Text(
                            item.balanceChange.toStringAsFixed(2),
                            style: TextStyle(color: Color(0xff666666)),
                          ))),
                        ],
                      ),
                    );
                  },
                ),
              ),
              products.infoData.length > 0
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (products.infoPage.value > 1) {
                              products.infoPage.value--;
                              products.getInfoData();
                            }
                          },
                          icon: Icon(
                            Icons.chevron_left,
                            color: products.infoPage.value > 1
                                ? Color(0xff48454e)
                                : Color(0xffcccccc),
                          ),
                        ),
                        Text(products.infoPage.value.toString()),
                        IconButton(
                          onPressed: () {
                            if (products.infoData.length >=
                                products.infoSize.value) {
                              products.infoPage.value++;
                              products.getInfoData();
                            }
                          },
                          icon: Icon(
                            Icons.chevron_right,
                            color: products.infoData.length <
                                    products.infoSize.value
                                ? Color(0xffcccccc)
                                : Color(0xff48454e),
                          ),
                        ),
                      ],
                    )
                  : Container(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: Text(
                          '暂无数据',
                          style: TextStyle(color: Color(0xff999999)),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class BuildContainer extends StatelessWidget {
  final Widget child;

  const BuildContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: child,
    );
  }
}

class GridTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const GridTile({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: TextStyle(color: Color(0xff999999), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
