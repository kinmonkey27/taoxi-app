import 'package:boss_im/components/button.dart';
import 'package:boss_im/components/divider.dart';
import '../business_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class BusinessApplyPage extends StatefulWidget {
  const BusinessApplyPage({super.key});

  @override
  State<BusinessApplyPage> createState() => _BusinessApplyPageState();
}

class _BusinessApplyPageState extends State<BusinessApplyPage> {
  final logic = Get.find<BusinessLogic>();
  @override
  void dispose() {
    logic.thumb.value = '';
    logic.imageList.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('立即申请'),
      ),
      body: ListView(
        padding: EdgeInsets.all(15.w),
        children: [
          containerBuild(
            children: [
              applyField(
                label: '真实姓名',
                onChanged: (newValue) => logic.name.value = newValue,
              ),
              const DividerLine(padding: 0),
              applyField(
                label: '联系方式',
                onChanged: (newValue) => logic.mobile.value = newValue,
              ),
              const DividerLine(padding: 0),
              applyField(
                label: '店铺名称',
                onChanged: (newValue) => logic.title.value = newValue,
              ),
              const DividerLine(padding: 0),
              applyField(
                label: '店铺地址',
                onChanged: (newValue) => logic.address.value = newValue,
              ),
              const DividerLine(padding: 0),
              SizedBox(height: 15.w),
              Text(
                '服务介绍',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 15.w),
              TextFormField(
                style: TextStyle(
                  color: Color(0xff1E242E),
                  fontSize: 14,
                ),
                maxLines: null,
                minLines: 3,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6.r),
                    borderSide: BorderSide.none,
                  ),
                  hintText: '请输入店铺提供的服务',
                  hintStyle: TextStyle(color: Color(0xff999999), fontSize: 14),
                  filled: true,
                  fillColor: const Color(0xffF8F9FA),
                ),
                onChanged: (newValue) => logic.intro.value = newValue,
              ),
            ],
          ),
          SizedBox(height: 10.w),
          Obx(
            () => containerBuild(
              children: [
                Text(
                  '营业执照',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 5.w),
                Text(
                  '拍摄时请确保执照边角完整，字迹清晰，亮度均匀拍摄',
                  style: TextStyle(fontSize: 13, color: Color(0xff999999)),
                ),
                SizedBox(height: 15.h),
                InkWell(
                  onTap: () async {
                    await logic.pickImage(true);
                  },
                  child: Container(
                    height: 200.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: (logic.thumb.value.isNotEmpty
                                ? NetworkImage(logic.thumb.value)
                                : const AssetImage(
                                    'assets/images/business_apply_license.png'))
                            as ImageProvider<Object>,
                      ),
                    ),
                    padding: EdgeInsets.only(bottom: 15.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 14,
                          color: Color(0xff666666),
                        ),
                        Text(
                          '点击上传',
                          style:
                              TextStyle(fontSize: 12, color: Color(0xff666666)),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '营业执照',
                          style:
                              TextStyle(fontSize: 12, color: Color(0xff4A66F8)),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 10.w),
          Obx(
            () => containerBuild(
              children: [
                Text('门店照片'),
                SizedBox(height: 4.h),
                Text(
                  '门头+店内环境，请上传2-9张',
                  style: TextStyle(fontSize: 13, color: Color(0xff999999)),
                ),
                SizedBox(height: 15.h),
                GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.0,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: logic.imageList.length + 1,
                  itemBuilder: (context, index) {
                    if (index == logic.imageList.length) {
                      return GestureDetector(
                        onTap: () async {
                          await logic.pickImages(true);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xfff6f6f7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.photo_camera,
                            color: Color(0xffd8d8d8),
                          ),
                        ),
                      );
                    }
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        image: DecorationImage(
                          image: NetworkImage(logic.imageList[index]),
                          alignment: Alignment.topCenter,
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: GestureDetector(
                        onTap: () => logic.imageList.removeAt(index),
                        child: Transform.translate(
                          offset: Offset(48.w, -48.h),
                          child: Icon(Icons.cancel, color: Color(0xff999999)),
                        ),
                      ),
                    );
                  },
                ),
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
            text: '提交',
            onPressed: logic.apply,
          ),
        ),
      ),
    );
  }

  Widget containerBuild({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }

  Widget applyField({
    required String label,
    required Function(String) onChanged,
  }) {
    return TextFormField(
      style: const TextStyle(
        color: Color(0xff1E242E),
        fontSize: 14,
      ),
      textAlign: TextAlign.right,
      maxLines: label == '店铺地址' ? null : 1,
      minLines: 1,
      decoration: InputDecoration(
        prefixIcon: Container(
          alignment: Alignment.centerLeft,
          width: 100.w,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        hintText: '请输入',
        hintStyle: const TextStyle(
          color: Color(0x501E242E),
          fontSize: 14,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 0),
        border: const OutlineInputBorder(borderSide: BorderSide.none),
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '$label不能为空';
        }
        return null;
      },
      onChanged: onChanged,
    );
  }
}

class PhotoView extends StatelessWidget {
  final List<String> imageUrls;
  final int initialIndex;

  const PhotoView({
    super.key,
    required this.imageUrls,
    required this.initialIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PhotoViewGallery.builder(
            itemCount: imageUrls.length,
            builder: (_, i) => PhotoViewGalleryPageOptions(
              imageProvider: NetworkImage(imageUrls[i]),
              initialScale: PhotoViewComputedScale.contained,
            ),
            pageController: PageController(initialPage: initialIndex),
            backgroundDecoration:
                const BoxDecoration(color: Colors.transparent),
          ),
          // 点击任意处退出
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              behavior: HitTestBehavior.opaque,
            ),
          ),
        ],
      ),
    );
  }
}
