import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import 'package:boss_im/getX/user_logic.dart';
import 'package:boss_im/pages/work/module/info/info_logic.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AuthPage extends StatelessWidget {
  final user = Get.find<UserLogic>();
  final logic = Get.find<InfoLogic>();
  AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text('realNameVerification'.tr),
        ),
        body: Form(
          key: logic.formKey,
          child: ListView(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: const BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    )),
                child: Row(
                  children: [
                    Text('idType'.tr),
                    Spacer(),
                    Text(
                      'idResidentCard'.tr,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const DividerLine(),
              TextFormField(
                readOnly:
                    user.userModel.value?.idAuthStatus == 1 ? true : false,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  prefixIcon: Container(
                    padding: const EdgeInsets.only(left: 16),
                    alignment: Alignment.centerLeft,
                    width: 100,
                    child: Text('realName'.tr),
                  ),
                  hintText: 'input'.trArgs(['']),
                  filled: true,
                  fillColor: const Color(0xffffffff),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide.none,
                  ),
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'cannotBeEmpty'.trArgs(['realName'.tr]);
                  }
                  return null; // 返回 null 表示校验通过
                },
                onChanged: (value) => logic.name.value = value,
              ),
              const DividerLine(),
              TextFormField(
                readOnly:
                    user.userModel.value?.idAuthStatus == 1 ? true : false,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  prefixIcon: Container(
                    padding: const EdgeInsets.only(left: 16),
                    alignment: Alignment.centerLeft,
                    width: 100,
                    child: Text('idNumber'.tr),
                  ),
                  hintText: 'input'.trArgs(['']),
                  filled: true,
                  fillColor: const Color(0xffffffff),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide.none,
                  ),
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'cannotBeEmpty'.trArgs(['idNumber'.tr]);
                  }
                  if (value.length != 18) {
                    return 'pleaseEnter18DigitID'.tr;
                  }
                  return null; // 返回 null 表示校验通过
                },
                onChanged: (value) => logic.idCard.value = value,
              ),
              const DividerLine(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16.h),
                color: Color(0xffffffff),
                child: Row(
                  children: [
                    Text('mobile'.tr),
                    Spacer(),
                    Text(
                      user.userModel.value!.mobile,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: user.userModel.value?.idAuthStatus != 1
            ? Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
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
                          width: 16,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'iHaveReadAndAgree'.tr,
                          style: TextStyle(fontSize: 12.w),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.protocolDetailPage,
                                arguments: {'code': 'auth'});
                          },
                          child: Text(
                            'realNameAuthenticationServiceAgreement'.tr,
                            style: TextStyle(
                                color: Color(0xff2455FF), fontSize: 12.w),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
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
                        text: 'submit'.tr,
                        onPressed: logic.updateAuth,
                      ),
                    ),
                  ),
                ],
              )
            : null,
      ),
    );
  }
}
