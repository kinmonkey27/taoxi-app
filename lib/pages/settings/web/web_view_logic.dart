import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewLogic extends GetxController {
  late WebViewController controller;
  var title = ''.obs;
  var url = ''.obs;

  @override
  void onInit() {
    final args = Get.arguments;
    url.value = args['url'];
    title.value = args['title'];
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url.value));
    super.onInit();
  }

  Future<bool> onWillPop() async {
    if (await controller.canGoBack()) {
      controller.goBack();
      return false;
    }
    return true;
  }
}
