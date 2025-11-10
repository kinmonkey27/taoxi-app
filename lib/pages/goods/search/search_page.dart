import 'package:boss_im/pages/goods/goods_logic.dart';
import 'package:boss_im/pages/goods/search/search_logic.dart';
import 'package:boss_im/utils/i18n.dart';
import 'package:boss_im/widget/list.dart';
import 'package:boss_im/widget/null_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});
  final logic = Get.find<SearchLogic>();
  final goods = Get.find<GoodsLogic>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: search(),
        actions: [SizedBox(width: 16.w)],
      ),
      body: Obx(
        () {
          final list = logic.baseLogic.list;
          return list.isEmpty && logic.isSearch.value
              ? NullPage()
              : RefreshList(
                  controller: logic.baseLogic.refreshController,
                  onRefresh: logic.baseLogic.onRefresh,
                  onLoading: logic.baseLogic.onLoading,
                  child: GridView.builder(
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
                      return listItem(item);
                    },
                  ),
                );
        },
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
              controller: logic.searchKey,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                  borderSide: BorderSide.none,
                ),
                hintText: hint('searchContent'),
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
                'btn.search'.tr,
                style: TextStyle(fontSize: 12.w, fontWeight: FontWeight.normal),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget listItem(item) {
    return InkWell(
      onTap: () => goods.getDetail(item.uuid),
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
                          'shop.reward'.tr,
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
                          '${item.givePoint} ${'shop.points'.tr}',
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
  }
}
