import 'package:boss_im/widget/divider.dart';
import 'package:boss_im/widget/rowTile.dart';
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
        title: Text('settings.agreements'.tr),
      ),
      body: SettingView(
        children: [
          RowTile(
              title: 'agreement.user'.tr,
              onTap: () => Get.toNamed(AppRoutes.protocolDetailPage,
                  arguments: {'code': 'policy'})),
          const DividerLine(),
          RowTile(
            title: 'agreement.privacy'.tr,
            onTap: () => Get.toNamed(AppRoutes.protocolDetailPage,
                arguments: {'code': 'user_agreet'}),
          )
        ],
      ),
    );
  }
}
