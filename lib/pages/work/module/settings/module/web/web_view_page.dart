import 'web_view_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:get/get.dart';

class WebViewPage extends StatelessWidget {
  final logic = Get.find<WebViewLogic>();

  WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    print("✅ WebViewPage.build() 被调用");

    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final canPop = await logic.onWillPop();
        if (canPop && context.mounted) return Get.back();
      },
      child: Obx(
        () => Scaffold(
          backgroundColor: Color(0xffffffff),
          appBar: AppBar(
            title: Text(logic.title),
            actions: [
              IconButton(
                onPressed: () =>
                    Get.until((route) => route.settings.name == AppRoutes.home),
                icon: Icon(Icons.close),
              )
            ],
          ),
          body: WebViewWidget(controller: logic.controller),
        ),
      ),
    );
  }
}
