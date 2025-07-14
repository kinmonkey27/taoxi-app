import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:boss_im/api/helper.dart';

class ProtocolDetailPage extends StatefulWidget {
  const ProtocolDetailPage({super.key});

  @override
  State<ProtocolDetailPage> createState() => _ProtocolDetailPageState();
}

class _ProtocolDetailPageState extends State<ProtocolDetailPage> {
  late String code;
  late String? title = '';
  late String? content = '';

  getDetail() async {
    try {
      final Map<String, dynamic> data = await getProtocolDetail(code);
      final Protocol protocol = Protocol.fromJson(data);
      setState(() {
        title = protocol.title;
        content = protocol.content;
      });
    } catch (e) {
      print('Error fetching protocol detail: $e');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Protocol? args =
        ModalRoute.of(context)?.settings.arguments as Protocol?;

    if (args != null) {
      code = args.code!;
      getDetail();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: AppBar(
        title: Text(title!),
      ),
      body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            HtmlWidget(
              content!,
              textStyle: const TextStyle(fontSize: 16.0),
            ),
          ]),
    );
  }
}

class Protocol {
  String? code;
  String? title;
  String? content;

  Protocol({
    this.code,
    this.title,
    this.content,
  });

  factory Protocol.fromJson(Map<String, dynamic> json) {
    return Protocol(
      code: json['code'],
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}
