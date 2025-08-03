import 'package:boss_im/api/feedback.dart';
import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/image_view.dart';
import 'package:boss_im/components/toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController desc = TextEditingController();
  String platformValue = '';
  var imageList = <String>[].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('feedback'.tr),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Color(0xffffffff),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'problemDescription'.tr,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 4),
              TextFormField(
                controller: desc,
                maxLines: null,
                minLines: 3,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'descriptionInputPrompt'.tr,
                  hintStyle: TextStyle(
                      color: Color(0xffcccccc),
                      fontWeight: FontWeight.normal,
                      fontSize: 14),
                ),
              ),
              Obx(
                () => GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.0,
                    crossAxisSpacing: 12,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: imageList.length + (imageList.length < 3 ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == imageList.length && imageList.length < 3) {
                      return GestureDetector(
                        onTap: () async => await pickImages(imageList),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xffF2F3F7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.photo_camera,
                                size: 28,
                                color: Color(0xffcccccc),
                              ),
                              Text(
                                'uploadImage'.tr,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff999999),
                                ),
                              ),
                              Text(
                                'maxThreeImages'.tr,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff999999),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        image: DecorationImage(
                          image: NetworkImage(imageList[index]),
                          alignment: Alignment.topCenter,
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: InkWell(
                        onTap: () {
                          Get.to(
                              () => ImageView(list: imageList, index: index));
                        },
                        child: GestureDetector(
                          onTap: () => imageList.removeAt(index),
                          child: Transform.translate(
                            offset: Offset(52.w, -52.h),
                            child: Icon(Icons.cancel, color: Color(0xff999999)),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          boxShadow: [
            BoxShadow(
              color: const Color(0xffDFDFDF),
              spreadRadius: .2,
            ),
          ],
        ),
        child: SafeArea(
          child: AuthButton(
            text: 'submit'.tr,
            onPressed: () async {
              if (desc.text.isEmpty) {
                return ToastTitle.showToast(
                    'cannotBeEmpty'.trArgs(['problemDescription'.tr]));
              }
              try {
                await uploadFeedback({
                  'desc': desc.text,
                  'images': imageList,
                });
                ToastTitle.showToast('success'.trArgs(['submit'.tr]));
                Get.back();
              } catch (e) {
                print(e);
              }
            },
          ),
        ),
      ),
    );
  }
}
