import 'protocol_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProtocolDetailPage extends StatelessWidget {
  final logic = Get.find<ProtocolLogic>();
  ProtocolDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.grey[100],
          title: Text(logic.title.value),
        ),
        body: logic.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                children: [
                  HtmlWidget(
                    logic.content.value,
                    textStyle: TextStyle(fontSize: 16.w),
                  ),
                ],
              ),
      ),
    );
  }
}
