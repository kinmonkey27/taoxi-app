import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/rowTile.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProtocolPage extends StatelessWidget {
  const ProtocolPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('协议'),
      ),
      body: SettingView(
        children: [
          RowTile(
              title: '隐私协议',
              onTap: () => Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: {'code': 'policy'})),
          const DividerLine(),
          RowTile(
            title: '用户协议',
            onTap: () => Get.toNamed(AppRoutes.protocolDetailPage,
                arguments: {'code': 'user_agreet'}),
          )
        ],
      ),
    );
  }
}
