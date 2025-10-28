import 'package:boss_im/utils/public.dart';
import 'package:boss_im/widget/button.dart';
import 'package:boss_im/widget/dialog.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'logoff_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LogoffAccountPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<LogoffLogic>();
  LogoffAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('deactivateAccount'.tr),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        children: [
          Container(
            alignment: Alignment.center,
            child: Image.asset(
              'assets/images/icons/logoff.png',
              width: 80.w,
            ),
          ),
          if (user.userModel.value!.idAuthStatus == 1)
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Text(
                'boundAccounts'
                    .trArgs([user.userModel.value?.mobile.toString() ?? '']),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: const BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(16),
                )),
            child: const Column(
              children: [
                Text('账号一旦删除，将无法恢复。请务必仔细思考，谨慎操作'),
                SizedBox(height: 8),
                Text('删除后，你将无法登录、使用该账号。你使用该账号购买的应用、功能、服务等将无法保留'),
                SizedBox(height: 8),
                Text('1.注销后，你的账号信息、身份信息、会员权益、社区发布信息将被清空且无法恢复'),
                SizedBox(height: 8),
                Text('2.注销后，你的账号在BOSS App 上没有未提取的钱包相关财务，一旦删除将无法再次提取找回'),
                SizedBox(height: 8),
                Text(
                    '3.注销申请前，请检查确认:你的账号处于安全状态，钱包没有资金问题待结算，账号已解除与其他app或网站的授权绑定关系'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 36.h),
        decoration: const BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: Color(0xffDFDFDF),
              spreadRadius: .2,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConfirmButton(
              isPadding: false,
              text: 'confirmDeactivation'.tr,
              onPressed: logoffDialog,
            ),
            SizedBox(height: 8.h),
            bottomNavigation()
          ],
        ),
      ),
    );
  }

  Widget bottomNavigation() {
    return Obx(
      () => GestureDetector(
        onTap: () {
          logic.isChecked.value = !logic.isChecked.value;
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              logic.isChecked.value
                  ? 'assets/images/icons/check_true.png'
                  : 'assets/images/icons/check_false.png',
              width: 14.w,
            ),
            SizedBox(width: 4.w),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12.w,
                  color: const Color(0xff999999),
                ),
                children: [
                  TextSpan(text: 'agree.readAndAccept'.tr),
                  buildProtocolLink('agreement.user'.tr, 'user_agreet'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textLink(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(color: const Color(0xff7C7C7C), fontSize: 13.w),
      ),
    );
  }
}
