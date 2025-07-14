import 'package:boss_im/api/post.dart';
import 'package:boss_im/models/post.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class PostLogic extends GetxController {
  var data = <PostModel>[].obs;
  final postModel = Rx<PostModel?>(null);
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
          await getPostList({'page': page, 'size': size});
      final List<PostModel> newData =
          response.map((item) => PostModel.fromJson(item)).toList();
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
      final data = await getPostDetail({'uuid': id.value});
      postModel.value = PostModel.fromJson(data);
      await Get.toNamed(AppRoutes.postDetailPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> like() async {
    try {
      await updatePostTsan({'uuid': id.value});
      await getInfo();
    } catch (e) {
      print(e);
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }
}
