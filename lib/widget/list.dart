import 'package:boss_im/widget/null_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

// 定义获取数据的回调类型
typedef FetchDataFunction<T> = Future<List<T>> Function(int page, int size);

class BaseListLogic<T> {
  final RefreshController refreshController =
      RefreshController(initialRefresh: false);
  final FetchDataFunction<T> fetchData;

  int page = 1;
  int size = 10;
  var list = <T>[].obs;

  BaseListLogic({required this.fetchData});

  // 下拉刷新
  Future<void> onRefresh() async {
    try {
      page = 1;
      final data = await fetchData(page, size);
      list.value = data;
      refreshController.refreshCompleted();
    } catch (e) {
      print("Error loading data during refresh: $e");
      refreshController.refreshFailed();
    }
  }

  // 上拉加载更多
  Future<void> onLoading() async {
    try {
      page++;
      final data = await fetchData(page, size);
      list.addAll(data);
      if (data.length == size) {
        refreshController.loadComplete();
      } else {
        refreshController.loadNoData();
      }
    } catch (e) {
      print("Error loading more data: $e");
      page--;
      refreshController.loadFailed();
    }
  }
}

class RefreshList extends StatelessWidget {
  final RefreshController controller;
  final VoidCallback? onRefresh;
  final VoidCallback onLoading;
  final Widget child;
  final bool isEmpty; // 👈 新增：是否为空
  const RefreshList({
    super.key,
    required this.controller,
    this.onRefresh,
    required this.onLoading,
    required this.child,
    this.isEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    // 构建 footer
    final footer = CustomFooter(
      builder: (BuildContext context, LoadStatus? mode) {
        Widget body;
        switch (mode) {
          case LoadStatus.idle:
            body = const Text("上拉加载更多");
            break;
          case LoadStatus.loading:
            body = const CupertinoActivityIndicator();
            break;
          case LoadStatus.failed:
            body = const Text("加载失败，点击重试");
            break;
          case LoadStatus.canLoading:
            body = const Text("释放加载更多");
            break;
          default:
            body = const Text("没有更多了");
            break;
        }
        return SizedBox(height: 55, child: Center(child: body));
      },
    );
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      controller: controller,
      onRefresh: onRefresh,
      onLoading: onLoading,
      header: const WaterDropHeader(complete: Text('刷新成功')),
      footer: footer,
      child: isEmpty ? const NullPage() : child,
    );
  }
}
