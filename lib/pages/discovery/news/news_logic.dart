import 'package:boss_im/api/news.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/news.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class NewsLogic extends GetxController {
  late final BaseListLogic<NewsModel> baseLogic;
  final newsModel = Rx<NewsModel?>(null);
  int page = 1;
  int size = 10;
  var id = 0.obs;
  @override
  void onInit() {
    baseLogic = BaseListLogic<NewsModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<NewsModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getNewsList(params);
    return response.map((item) => NewsModel.fromJson(item)).toList();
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
}
