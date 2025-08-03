import 'package:boss_im/api/post.dart';
import 'package:boss_im/components/list.dart';
import 'package:boss_im/models/post.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:get/get.dart';

class PostLogic extends GetxController {
  late final BaseListLogic<PostModel> baseLogic;
  final postModel = Rx<PostModel?>(null);
  int page = 1;
  int size = 10;
  var id = 0.obs;
  @override
  void onInit() {
    baseLogic = BaseListLogic<PostModel>(fetchData: getList);
    baseLogic.onRefresh();
    super.onInit();
  }

  Future<List<PostModel>> getList(int page, int size) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    final List<dynamic> response = await getPostList(params);
    return response.map((item) => PostModel.fromJson(item)).toList();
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
}
