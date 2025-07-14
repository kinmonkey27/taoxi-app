import 'package:boss_im/models/data.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffffffff),
        title: Text(title),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: WebViewWidget(controller: _controller),
          ),
          if (isLoading)
            const Center(child: CircularProgressIndicator()), // 加载中时显示进度条
        ],
      ),
    );
  }
}
