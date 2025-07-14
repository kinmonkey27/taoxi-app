import 'package:boss_im/api/auth.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LogoffAccountPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<UserLogic>();
  LogoffAccountPage({super.key});

  update() async {
    try {
      await loginOut({'mobile': '', 'sms_code': ''});
      logic.logout();
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('注销账号'),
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
                '注销 ${user.userModel.value?.mobile} 绑定的账号',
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
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
          decoration: const BoxDecoration(
            color: Color(0xffffffff),
            boxShadow: [
              BoxShadow(
                color: Color(0xffDFDFDF),
                spreadRadius: .2,
              ),
            ],
          ),
          child: SafeArea(
            child: AuthButton(
              text: '确认注销',
              onPressed: () async {
                var confirm = await Get.dialog(
                    const CustomDialog(title: '注销后账号等信息无法再被恢复，确定要注销？'));
                if (confirm == true) {
                  if (user.userModel.value!.idAuthStatus == 1) {
                    Get.back();
                    Get.toNamed(AppRoutes.logoffDetailPage);
                  } else {
                    update();
                  }
                }
              },
            ),
          )),
    );
  }
}
