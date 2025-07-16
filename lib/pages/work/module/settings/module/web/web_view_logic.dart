import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewLogic extends GetxController {
  late WebViewController controller;
  var title = '';
  var url = '';

  @override
  void onInit() {
    print("onInit 被调用");
    print("Get.arguments = ${Get.arguments}"); // 看看是否为 null
    final args = Get.arguments;
    url = args['url'];
    title = args['title'];
    print(url);

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));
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
