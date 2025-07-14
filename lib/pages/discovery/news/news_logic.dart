import 'package:boss_im/api/news.dart';
import 'package:boss_im/models/news.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class NewsLogic extends GetxController {
  var data = <NewsModel>[].obs;
  final newsModel = Rx<NewsModel?>(null);
  int page = 1;
  int size = 10;
  var id = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getList();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final List<dynamic> response =
          await getNewsList({'page': page, 'size': size});
      final List<NewsModel> newData =
          response.map((item) => NewsModel.fromJson(item)).toList();
      if (isRefresh) {
        data.value = newData;
      } else {
        data.addAll(newData);
      }
      page++;
    } catch (e) {
      print(e);
    }
  }

  Future<void> getInfo() async {
    try {
      final data = await getNewsDetail({'uuid': id.value});
      newsModel.value = NewsModel.fromJson(data);
      await Get.toNamed(AppRoutes.newsDetailPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> like() async {
    try {
      await updateNewsTsan({'uuid': id.value});
      await getInfo();
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
