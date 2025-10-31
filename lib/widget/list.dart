// import 'package:boss_im/widget/null_page.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
//
// // 定义获取数据的回调类型
// typedef FetchDataFunction<T> = Future<List<T>> Function(int page, int size);
//
// class BaseListLogic<T> {
//   final RefreshController refreshController =
//       RefreshController(initialRefresh: false);
//   final FetchDataFunction<T> fetchData;
//
//   int page = 1;
//   int size = 10;
//   var list = <T>[].obs;
//
//   BaseListLogic({required this.fetchData});
//
//   // 下拉刷新
//   Future<void> onRefresh() async {
//     try {
//       page = 1;
//       final data = await fetchData(page, size);
//       list.value = data;
//       refreshController.refreshCompleted();
//     } catch (e) {
//       print("Error loading data during refresh: $e");
//       refreshController.refreshFailed();
//     }
//   }
//
//   // 上拉加载更多
//   Future<void> onLoading() async {
//     try {
//       page++;
//       final data = await fetchData(page, size);
//       list.addAll(data);
//       if (data.length == size) {
//         refreshController.loadComplete();
//       } else {
//         refreshController.loadNoData();
//       }
//     } catch (e) {
//       print("Error loading more data: $e");
//       page--;
//       refreshController.loadFailed();
//     }
//   }
// }
//
// class RefreshList extends StatelessWidget {
//   final RefreshController controller;
//   final VoidCallback? onRefresh;
//   final VoidCallback onLoading;
//   final Widget child;
//   final bool isEmpty; // 👈 新增：是否为空
//   const RefreshList({
//     super.key,
//     required this.controller,
//     this.onRefresh,
//     required this.onLoading,
//     required this.child,
//     this.isEmpty = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     // 构建 footer
//     final footer = CustomFooter(
//       builder: (BuildContext context, LoadStatus? mode) {
//         Widget body;
//         if (mode == LoadStatus.idle) {
//           body = const Text("上拉加载更多");
//         } else if (mode == LoadStatus.loading) {
//           body = const CupertinoActivityIndicator();
//         } else if (mode == LoadStatus.failed) {
//           body = const Text("加载失败，点击重试");
//         } else if (mode == LoadStatus.canLoading) {
//           body = const Text("释放加载更多");
//         } else {
//           body = const Text("没有更多数据了");
//         }
//         return SizedBox(
//           height: 55.0,
//           child: Center(child: body),
//         );
//       },
//     );
//     return SmartRefresher(
//       enablePullDown: true,
//       enablePullUp: true,
//       controller: controller,
//       onRefresh: onRefresh,
//       onLoading: onLoading,
//       header: const WaterDropHeader(
//         complete: Text('刷新成功'),
//       ),
//       footer: isEmpty ? null : footer,
//       child: isEmpty ? const NullPage() : child,
//     );
//   }
// }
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
  var error = false.obs;
  var page = 1;
  final int size = 10;

  BaseListLogic({required this.fetchData});

  /// 刷新数据
  Future<void> onRefresh() async {
    try {
      loading.value = true;
      error.value = false;
      page = 1;
      final data = await fetchData(page, size);
      list.assignAll(data);
      refreshController.refreshCompleted();
    } catch (e) {
      error.value = true;
      refreshController.refreshFailed();
    } finally {
      loading.value = false;
    }
  }

  /// 加载更多
  Future<void> onLoading() async {
    try {
      page++;
      final data = await fetchData(page, size);
      if (data.isEmpty) {
        refreshController.loadNoData();
        return;
      }
      list.addAll(data);
      refreshController.loadComplete();
    } catch (e) {
      page--;
      refreshController.loadFailed();
    }
  }
}

/// 通用刷新 + 列表组件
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
      // 加载中
      if (logic.loading.value && logic.list.isEmpty) {
        return const Center(child: CupertinoActivityIndicator());
      }

      // 错误状态
      if (logic.error.value && logic.list.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('加载失败，请重试'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: logic.onRefresh,
                child: const Text('重新加载'),
              ),
            ],
          ),
        );
      }

      // 空数据
      if (logic.list.isEmpty) {
        return SmartRefresher(
          controller: logic.refreshController,
          onRefresh: logic.onRefresh,
          enablePullUp: false,
          header: const WaterDropHeader(),
          child: const NullPage(),
        );
      }

      // 正常列表
      return SmartRefresher(
        controller: logic.refreshController,
        enablePullDown: true,
        enablePullUp: true,
        onRefresh: logic.onRefresh,
        onLoading: logic.onLoading,
        header: const WaterDropHeader(),
        footer: CustomFooter(
          builder: (context, mode) {
            Widget body;
            if (mode == LoadStatus.idle) {
              body = const Text("上拉加载更多");
            } else if (mode == LoadStatus.loading) {
              body = const CupertinoActivityIndicator();
            } else if (mode == LoadStatus.failed) {
              body = const Text("加载失败，点击重试");
            } else if (mode == LoadStatus.canLoading) {
              body = const Text("释放加载更多");
            } else {
              body = const Text("没有更多数据了");
            }
            return SizedBox(height: 55, child: Center(child: body));
          },
        ),
        child: ListView.separated(
          padding: padding,
          itemCount: logic.list.length,
          separatorBuilder: (_, __) => const Divider(height: 0),
          itemBuilder: (context, index) {
            final item = logic.list[index];
            return itemBuilder(item, index);
          },
        ),
      );
    });
  }
}
