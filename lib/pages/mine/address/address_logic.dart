import 'package:boss_im/api/address.dart';
import 'package:boss_im/models/address.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:boss_im/widget/toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AddressLogic extends GetxController {
  final list = <AddressModel>[].obs;
  final addressModel = Rx<AddressModel?>(null);
  final type = ''.obs;
  final title = Rx<String>('');
  final uuid = Rx<num>(0);
  final isCommon = Rx<num>(0);

  final name = TextEditingController().obs;
  final mobile = TextEditingController().obs;
  final address = TextEditingController().obs;

  final nameFocus = FocusNode().obs;
  final mobileFocus = FocusNode().obs;
  final addressFocus = FocusNode().obs;

  @override
  void onInit() {
    final arguments = Get.arguments;
    type.value = arguments?['type'] ?? '';
    getList();
    _addListeners(
        [name, mobile, address, nameFocus, mobileFocus, addressFocus]);
    super.onInit();
  }

  void _addListeners(List<Rx<dynamic>> observables) {
    for (var obs in observables) {
      obs.value.addListener(obs.refresh);
    }
  }

  Future<void> getList() async {
    try {
      final List<dynamic> res = await getAddressList();
      list.value = res.map((item) => AddressModel.fromJson(item)).toList();
    } catch (e) {
      print(e);
    }
  }

  Future<void> getInfo(id) async {
    try {
      final data = await getAddressInfo({'uuid': id});
      name.value.text = data['name'];
      mobile.value.text = data['mobile'];
      address.value.text = data['address'];
      uuid.value = data['uuid'];
      isCommon.value = data['is_common'];
    } catch (e) {
      print(e);
    }
  }

  void goEdit({num? uuid}) {
    this.uuid.value = uuid ?? 0; // 0 表示新增
    title.value = uuid == null ? '添加地址'.tr : '编辑地址'.tr;
    uuid == null ? _clearForm() : getInfo(uuid);
    Get.toNamed(AppRoutes.addressDetailPage);
  }

  Future<void> setCommon(id) async {
    try {
      final data = await getAddressInfo({'uuid': id});
      final params = {
        'name': data['name'],
        'mobile': data['mobile'],
        'address': data['address'],
        'is_common': 1 - data['is_common'],
        'uuid': data['uuid'],
      };
      await updateAddress(params);
      getList();
      ToastTitle.showToast('编辑成功');
    } catch (e) {
      print(e);
    }
  }

  void _clearForm() {
    name.value.clear();
    mobile.value.clear();
    address.value.clear();
    isCommon.value = 0;
  }

  // 保存（新增或编辑）
  Future<void> confirm() async {
    try {
      final params = {
        'name': name.value.text,
        'mobile': mobile.value.text,
        'address': address.value.text,
        'is_common': isCommon.value,
        if (uuid.value != 0) 'uuid': uuid.value,
      };
      final data = await updateAddress(params);
      ToastTitle.showToast(uuid.value == 0 ? '添加成功' : '编辑成功');
      getList();
      Get.back();
      if ((type.value) == 'order') {
        Get.back(result: AddressModel.fromJson(data));
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> delete(uuid) async {
    try {
      await deleteAddress({'uuid': uuid});
      getList();
      ToastTitle.showToast('删除成功');
    } catch (e) {
      print(e);
    }
  }

  @override
  void onClose() {
    name.value.dispose();
    mobile.value.dispose();
    address.value.dispose();
    nameFocus.value.dispose();
    mobileFocus.value.dispose();
    addressFocus.value.dispose();
    super.onClose();
  }
}
