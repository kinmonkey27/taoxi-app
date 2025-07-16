import 'package:boss_im/models/data.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:get/get.dart';

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late WebViewController _controller;
  String title = '';
  String? url;
  bool isLoading = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final receivedValue = ModalRoute.of(context)!.settings.arguments as Item;
    title = receivedValue.title;
    url = receivedValue.url;
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (String url) {
          setState(() {
            isLoading = true; // 开始加载页面时设置为true
          });
        },
        onPageFinished: (String url) {
          setState(() {
            isLoading = false; // 页面加载完成时设置为false
          });
        },
      ))
      ..loadRequest(Uri.parse(url!));
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (await _controller.canGoBack()) {
          _controller.goBack();
          return false; // 阻止原生返回（即不关闭页面）
        } else {
          return true; // 允许关闭页面
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          actions: [
            IconButton(
              onPressed: () =>
                  Get.until((route) => route.settings.name == AppRoutes.home),
              icon: Icon(Icons.close),
            )
          ],
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Container(
                color: Color(0xffffffff),
                child: SafeArea(
                  child: WebViewWidget(controller: _controller),
                ),
              ),
      ),
    );
  }
}
