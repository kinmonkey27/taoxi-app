import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'null_page.dart';

/// 定义一个泛型的获取数据函数
typedef FetchDataFunction<T> = Future<List<T>> Function(int page, int size);

/// 封装基础分页逻辑
class BaseListLogic<T> extends GetxController {
  final RefreshController refreshController = RefreshController();
  final FetchDataFunction<T> fetchData;

  var list = <T>[].obs;
  var loading = false.obs;
  final page = 1.obs;
  final size = 10.obs;

  BaseListLogic({required this.fetchData});

  /// 刷新数据
  Future<void> onRefresh() async {
    try {
      loading.value = true;
      page.value = 1;
      final data = await fetchData(page.value, size.value);
      list.assignAll(data);
      refreshController.refreshCompleted();
    } catch (e) {
      refreshController.refreshFailed();
    } finally {
      loading.value = false;
    }
  }

  /// 加载更多
  Future<void> onLoading() async {
    try {
      page.value++;
      final data = await fetchData(page.value, size.value);
      if (data.isEmpty) {
        refreshController.loadNoData();
        return;
      }
      list.addAll(data);
      refreshController.loadComplete();
    } catch (e) {
      page.value--;
      refreshController.loadFailed();
    }
  }
}

/// 通用刷新 + 列表组件，支持外部传入骨架屏
class RefreshList<T> extends StatelessWidget {
  final BaseListLogic<T> logic;
  final Widget Function(T item, int index) itemBuilder;
  final EdgeInsets? padding;

  const RefreshList({
    super.key,
    required this.logic,
    required this.itemBuilder,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // ✅ 空数据
      if (logic.list.isEmpty) {
        return SmartRefresher(
          controller: logic.refreshController,
          onRefresh: logic.onRefresh,
          enablePullUp: false,
          header: const WaterDropHeader(complete: Text('刷新成功')),
          child: const NullPage(),
        );
      }

      // ✅ 正常列表
      return SmartRefresher(
        controller: logic.refreshController,
        enablePullDown: true,
        enablePullUp: true,
        onRefresh: logic.onRefresh,
        onLoading: logic.onLoading,
        header: const WaterDropHeader(complete: Text('刷新成功')),
        footer: CustomFooter(
          builder: (context, mode) {
            Widget body;
            switch (mode) {
              case LoadStatus.loading:
                body = const CupertinoActivityIndicator();
                break;
              case LoadStatus.failed:
                body = const Text("加载失败，点击重试");
                break;
              case LoadStatus.canLoading:
                body = const Text("释放加载更多");
                break;
              case LoadStatus.noMore:
                body = const Text("没有更多了");
                break;
              default:
                body = const Text("上拉加载更多");
            }
            return SizedBox(height: 55, child: Center(child: body));
          },
        ),
        child: ListView.separated(
          padding: padding,
          itemCount: logic.list.length,
          separatorBuilder: (_, __) => const Divider(height: 0),
          itemBuilder: (context, index) =>
              itemBuilder(logic.list[index], index),
        ),
      );
    });
  }

  /// 默认骨架屏样式（简洁灰块）
  Widget _defaultSkeleton() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 12, color: Colors.grey[300]),
                  const SizedBox(height: 8),
                  Container(height: 12, width: 120, color: Colors.grey[300]),
                ],
              ),
            ),
          ],
        ),
      );
}
