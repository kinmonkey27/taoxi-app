import 'dart:io';
import 'package:boss_im/api/alive.dart';
import 'package:boss_im/api/business.dart';
import 'package:boss_im/api/common.dart';
import 'package:boss_im/components/dialog.dart';
import 'package:boss_im/components/toast.dart';
import 'package:boss_im/models/alive.dart';
import 'package:boss_im/models/business.dart';
import 'package:boss_im/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessLogic extends GetxController {
  final finishKey = GlobalKey<FormState>();
  var amount = TextEditingController().obs;
  final aliveBalanceModel = Rx<AliveBalanceModel?>(null);
  var list = <BusinessModel>[].obs;
  var mineList = <BusinessModel>[].obs;
  final businessModel = Rx<BusinessModel?>(null);
  final settlementModel = Rx<SettlementModel?>(null);
  RxDouble payAmount = 0.0.obs; //所需总金额
  RxDouble payDifference = 0.0.obs; //折扣后金额
  RxDouble consumeAmount = 0.0.obs; //所需消费金总数
  RxDouble consumeDifference = 0.0.obs; //所需消费金差额
  var id = 0.obs;

  var discount = 0.00.obs;
  var name = ''.obs;
  var mobile = ''.obs;
  var title = ''.obs;
  var address = ''.obs;
  var intro = ''.obs;
  var thumb = ''.obs;
  var imageList = <String>[].obs;
  var isLoading = false.obs;
  var page = 1;
  var size = 10;
  var payType = 'ali'.obs;
  final List<Map<String, dynamic>> payList = [
    {
      'type': 'wechat',
      'title': '微信支付',
      'icon': 'assets/images/icons/wechat_logo.png',
    },
    {
      'type': 'ali',
      'title': '支付宝支付',
      'icon': 'assets/images/icons/alipay_logo.png',
    },
  ];

  @override
  void onInit() {
    getList();
    super.onInit();
  }

  Future<void> getList({bool isRefresh = false}) async {
    if (isRefresh) page = 1;
    try {
      final Map<String, dynamic> params = {
        'page': page,
        'size': size,
        'lng': 123,
        'lat': 456,
      };
      final response = await getBusinessList(params);
      final List<dynamic> data = response['list'];
      final List<BusinessModel> newData =
          data.map((item) => BusinessModel.fromJson(item)).toList();
      if (isRefresh) {
        list.value = newData;
      } else {
        list.addAll(newData);
      }
      page++;
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> getMineList() async {
    try {
      final List<dynamic> res = await getApplyList();
      mineList.value = res.map((item) => BusinessModel.fromJson(item)).toList();
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  refreshData() {
    getList(isRefresh: true);
  }

  Future<void> getInfo() async {
    try {
      final data = await getBusinessDetail({'uuid': id.value});
      businessModel.value = BusinessModel.fromJson(data);
      Get.toNamed(AppRoutes.businessDetailPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> getPledge() async {
    try {
      final data = await getPledgeInfo();
      settlementModel.value = SettlementModel.fromJson(data);
      Get.toNamed(AppRoutes.businessSettlementPage);
    } catch (e) {
      print(e);
    }
  }

  Future<void> pickImages(bool allowMultiple, {bool fromCamera = false}) async {
    final picker = ImagePicker();
    List<XFile> pickedImages;

    if (fromCamera) {
      final pickedFile = await picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        pickedImages = [pickedFile];
      } else {
        pickedImages = [];
      }
    } else {
      if (allowMultiple) {
        pickedImages = await picker.pickMultiImage();
      } else {
        final pickedFile = await picker.pickImage(source: ImageSource.gallery);
        if (pickedFile != null) {
          pickedImages = [pickedFile];
        } else {
          pickedImages = [];
        }
      }
    }
    if (isLoading.value) return;
    isLoading.value = true;
    for (var imageFile in pickedImages) {
      File convertedFile = File(imageFile.path);
      final data = await updateImg(convertedFile);
      imageList.add(data['source_url']);
    }
    isLoading.value = false;
  }

  Future<void> pickImage(bool allowMultiple, {bool fromCamera = false}) async {
    final picker = ImagePicker();
    XFile? pickedFile;
    try {
      if (fromCamera) {
        pickedFile = await picker.pickImage(source: ImageSource.camera);
      } else {
        pickedFile = await picker.pickImage(source: ImageSource.gallery);
      }
      if (pickedFile == null) return;
      if (isLoading.value) return;
      isLoading.value = true;
      File convertedFile = File(pickedFile.path);
      final data = await updateImg(convertedFile);
      thumb.value = data['source_url'];
    } catch (e) {
      print('图片选择或上传失败: $e');
    } finally {
      // 确保无论成功或失败都重置 loading 状态
      isLoading.value = false;
    }
  }

  Future<void> apply() async {
    final Map<String, dynamic> params = {
      'name': name.value,
      'mobile': mobile.value,
      'title': title.value,
      'address': address.value,
      'intro': intro.value,
      'thumb': thumb.value,
      'images': imageList.join(','),
    };
    try {
      await businessApply(params);
      Get.back();
      Dialog.businessDialog();
    } catch (e) {
      print(e);
    }
  }

  Future<void> getBalance() async {
    try {
      final data = await getAliveBalance();
      aliveBalanceModel.value = AliveBalanceModel.fromJson(data);
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> getDiscount() async {
    try {
      final data = await getConsume();
      discount.value = data['shopRate'];
      consumeAmount.value =
          (data['shopRate'] * payAmount.value * 100).roundToDouble() / 100;
      payDifference.value = payAmount.value - consumeAmount.value;
      double balance = aliveBalanceModel.value!.shopNum;
      if (balance >= consumeAmount.value) {
        consumeDifference.value = 0; // 足够，差额为 0
        print('✅ 余额充足');
      } else {
        consumeDifference.value = consumeAmount.value - balance;
        print('❌ 余额不足，还差 ${consumeDifference.value}');
      }
    } catch (e) {
      print("Error loading data: $e");
    }
  }

  Future<void> pay() async {
    final Map<String, dynamic> params = {
      'shop_id': id.value,
      'num': payAmount.value,
      'pay_type': 'ali',
    };
    final data = await payShop(params);
    final Uri url = Uri.parse(
      'alipays://platformapi/startapp?saId=10000007&clientVersion=3.7.0.0718&qrcode=${data['prePayTn']}',
    );
    if (consumeDifference.value > 0) return ToastTitle.showToast('消费金不足');
    try {
      bool canLaunch = await canLaunchUrl(url); // 检查是否支持
      if (canLaunch) {
        await launchUrl(url);
      } else {
        ToastTitle.showToast('未安装支付宝');
      }
    } catch (e) {
      print('打开支付宝失败: $e');
    }
  }
}
