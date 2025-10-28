import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AddressLogic extends GetxController {
  var title = ''.obs;
  final addressKey = GlobalKey<FormState>();
  final name = TextEditingController().obs;
  final phone = TextEditingController().obs;
  final address = TextEditingController().obs;
  final addressDetail = TextEditingController().obs;

  final nameFocus = FocusNode().obs;
  final phoneFocus = FocusNode().obs;
  final addressFocus = FocusNode().obs;
  final addressDetailFocus = FocusNode().obs;
  @override
  void onInit() {
    name.value.addListener(name.refresh);
    phone.value.addListener(phone.refresh);
    address.value.addListener(address.refresh);
    addressDetail.value.addListener(addressDetail.refresh);
    nameFocus.value.addListener(() => nameFocus.refresh());
    phoneFocus.value.addListener(() => phoneFocus.refresh());
    addressFocus.value.addListener(() => addressFocus.refresh());
    addressDetailFocus.value.addListener(() => addressDetailFocus.refresh());
    super.onInit();
  }

  @override
  void onClose() {
    name.value.dispose();
    phone.value.dispose();
    address.value.dispose();
    addressDetail.value.dispose();
    nameFocus.value.dispose();
    phoneFocus.value.dispose();
    addressFocus.value.dispose();
    addressDetail.value.dispose();
    super.onClose();
  }

  void goEdit(type) {
    if (type == 'add') {
      title.value = '添加地址';
      name.value.clear();
      phone.value.clear();
      address.value.clear();
      addressDetail.value.clear();
    }
    if (type == 'edit') {
      title.value = '编辑地址';
    }
    Get.toNamed(AppRoutes.addressDetailPage);
  }
}
