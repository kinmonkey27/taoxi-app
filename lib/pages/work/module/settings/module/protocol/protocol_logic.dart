import 'package:get/get.dart';
import 'package:boss_im/api/helper.dart';

class ProtocolLogic extends GetxController {
  var title = ''.obs;
  var content = ''.obs;
  var isLoading = true.obs;

  getDetail(code) async {
    try {
      final data = await getProtocolDetail(code);
      title.value = data['title'];
      content.value = data['content'];
    } catch (e) {
      print('Error fetching protocol detail: $e');
    } finally {
      isLoading.value = false; // 加载完成
    }
  }

  @override
  void onInit() {
    final args = Get.arguments;
    getDetail(args['code']);
    super.onInit();
  }
}
