import 'package:boss_im/api/feedback.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  var avatar = ''.obs;
  var nickname = ''.obs;
  var numberId = 0.obs;

  @override
  void initState() {
    super.initState();
    getInfo();
  }

  Future<void> getInfo() async {
    try {
      final data = await getServe();
      avatar.value = data['avatar'];
      nickname.value = data['nickname'];
      numberId.value = data['number_id'];
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('contactSupport'.tr),
        ),
        body: Obx(() {
          if (avatar.value.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 36.w, vertical: 10.h),
                margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: const Color(0xffffffff),
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Image.network(avatar.value, width: 48.w),
                      title: Text(
                        nickname.value,
                        style:
                            TextStyle(fontSize: 17.w, color: Color(0xff1E242E)),
                      ),
                      subtitle: Text(
                        numberId.value.toString(),
                        style: TextStyle(color: Color(0x501E242E)),
                      ),
                    ),
                    QrImageView(
                      data: 'qr.boss.top/${numberId.value}',
                      size: 260.w,
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'addBossFriend'.tr,
                style: TextStyle(color: Color(0x501E242E)),
              )
            ],
          );
        }));
  }
}
