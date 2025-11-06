import 'package:get/get.dart';
import 'package:boss_im/api/common.dart';

class ProtocolLogic extends GetxController {
  var title = ''.obs;
  var content = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    final args = Get.arguments;
    getDetail(args['code']);
    super.onInit();
  }

  getDetail(code) async {
    try {
      final data = await getProtocolDetail({'code': code});
      title.value = data['title'];
      content.value = data['content'];
    } catch (e) {
      print('Error fetching protocol detail: $e');
    } finally {
      isLoading.value = false; // 加载完成
    }
  }
}
